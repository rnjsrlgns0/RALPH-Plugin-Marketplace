#!/bin/bash
#
# RALPH (Rapid Autonomous Loop for Production Hardening)
# External Loop Control Script
#
# Usage:
#   ./loop.sh           # Build mode, infinite loop
#   ./loop.sh 20        # Build mode, max 20 iterations
#   ./loop.sh plan      # Plan mode, infinite loop
#   ./loop.sh plan 5    # Plan mode, max 5 iterations
#

set -e

# Configuration
CLAUDE_MODEL="${CLAUDE_MODEL:-sonnet}"
CLAUDE_FLAGS="${CLAUDE_FLAGS:---dangerously-skip-permissions}"
LOG_DIR="${LOG_DIR:-./logs}"
STOP_FILE=".ralph-stop"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Parse arguments
MODE="build"
MAX_ITERATIONS=0  # 0 = infinite

if [[ "$1" == "plan" ]]; then
    MODE="plan"
    shift
fi

if [[ "$1" =~ ^[0-9]+$ ]]; then
    MAX_ITERATIONS=$1
fi

# Create log directory
mkdir -p "$LOG_DIR"

# Logging function
log() {
    local level=$1
    shift
    local message="$@"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    case $level in
        INFO)  echo -e "${BLUE}[$timestamp]${NC} ${GREEN}[INFO]${NC} $message" ;;
        WARN)  echo -e "${BLUE}[$timestamp]${NC} ${YELLOW}[WARN]${NC} $message" ;;
        ERROR) echo -e "${BLUE}[$timestamp]${NC} ${RED}[ERROR]${NC} $message" ;;
    esac

    echo "[$timestamp] [$level] $message" >> "$LOG_DIR/ralph.log"
}

# Check for stop file
check_stop() {
    if [[ -f "$STOP_FILE" ]]; then
        log INFO "Stop file detected. Cleaning up and exiting..."
        rm -f "$STOP_FILE"
        exit 0
    fi
}

# Check completion conditions
check_completion() {
    if [[ "$MODE" == "plan" ]]; then
        # Planning is complete when IMPLEMENTATION_PLAN.md exists and has content
        if [[ -f "IMPLEMENTATION_PLAN.md" ]] && [[ -s "IMPLEMENTATION_PLAN.md" ]]; then
            # Check if all items are analyzed (no more TODOs to add)
            if grep -q "## Status: Complete" "IMPLEMENTATION_PLAN.md" 2>/dev/null; then
                log INFO "Planning phase complete!"
                return 0
            fi
        fi
    else
        # Building is complete when all items in IMPLEMENTATION_PLAN.md are checked
        if [[ -f "IMPLEMENTATION_PLAN.md" ]]; then
            local total=$(grep -c '^\s*- \[' "IMPLEMENTATION_PLAN.md" 2>/dev/null || echo "0")
            local completed=$(grep -c '^\s*- \[x\]' "IMPLEMENTATION_PLAN.md" 2>/dev/null || echo "0")

            if [[ "$total" -gt 0 ]] && [[ "$total" -eq "$completed" ]]; then
                log INFO "All tasks completed! ($completed/$total)"
                return 0
            fi
            log INFO "Progress: $completed/$total tasks completed"
        fi
    fi
    return 1
}

# Get the appropriate prompt file
get_prompt_file() {
    if [[ "$MODE" == "plan" ]]; then
        echo "PROMPT_plan.md"
    else
        echo "PROMPT_build.md"
    fi
}

# Run Claude Code
run_claude() {
    local iteration=$1
    local prompt_file=$(get_prompt_file)
    local log_file="$LOG_DIR/iteration_${iteration}_$(date '+%Y%m%d_%H%M%S').log"

    if [[ ! -f "$prompt_file" ]]; then
        log ERROR "Prompt file not found: $prompt_file"
        log INFO "Please create $prompt_file or run '/ralph-plan' to generate it"
        exit 1
    fi

    log INFO "Starting iteration $iteration in $MODE mode..."
    log INFO "Using prompt: $prompt_file"

    # Build Claude command
    local claude_cmd="claude"

    # Add model flag if specified
    if [[ "$CLAUDE_MODEL" != "sonnet" ]]; then
        claude_cmd="$claude_cmd --model $CLAUDE_MODEL"
    fi

    # Add custom flags
    claude_cmd="$claude_cmd $CLAUDE_FLAGS"

    # Add prompt file
    claude_cmd="$claude_cmd --system-prompt \"$(cat $prompt_file)\""

    # Add the instruction
    if [[ "$MODE" == "plan" ]]; then
        claude_cmd="$claude_cmd -p \"Analyze specs/ directory and update IMPLEMENTATION_PLAN.md. Follow PROMPT_plan.md instructions.\""
    else
        claude_cmd="$claude_cmd -p \"Continue implementing from IMPLEMENTATION_PLAN.md. Follow PROMPT_build.md instructions and AGENTS.md validation rules.\""
    fi

    # Execute
    log INFO "Executing: $claude_cmd"
    eval "$claude_cmd" 2>&1 | tee "$log_file"

    local exit_code=${PIPESTATUS[0]}

    if [[ $exit_code -ne 0 ]]; then
        log WARN "Claude exited with code $exit_code"
    fi

    return $exit_code
}

# Cleanup function
cleanup() {
    log INFO "Received interrupt signal. Cleaning up..."
    rm -f "$STOP_FILE"
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Main loop
main() {
    log INFO "=========================================="
    log INFO "RALPH - Rapid Autonomous Loop for Production Hardening"
    log INFO "Mode: $MODE"
    log INFO "Max iterations: $([ $MAX_ITERATIONS -eq 0 ] && echo 'infinite' || echo $MAX_ITERATIONS)"
    log INFO "=========================================="

    local iteration=1

    while true; do
        # Check stop conditions
        check_stop

        # Check completion
        if check_completion; then
            log INFO "=========================================="
            log INFO "RALPH loop completed successfully!"
            log INFO "Total iterations: $((iteration - 1))"
            log INFO "=========================================="
            exit 0
        fi

        # Check max iterations
        if [[ $MAX_ITERATIONS -gt 0 ]] && [[ $iteration -gt $MAX_ITERATIONS ]]; then
            log WARN "Maximum iterations ($MAX_ITERATIONS) reached"
            exit 0
        fi

        # Run Claude
        run_claude $iteration

        # Brief pause between iterations
        log INFO "Waiting 2 seconds before next iteration..."
        sleep 2

        ((iteration++))
    done
}

# Entry point
main
