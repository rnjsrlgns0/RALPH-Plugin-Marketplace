---
name: branch-manager
description: This skill should be used when managing Git branches throughout the development workflow. Use when creating feature branches before coding work, merging branches after task completion, or cleaning up branches. Automatically activated after task-planner and memory-bank-updater skills, or when user requests branch management (e.g., "브랜치 관리해줘"). Essential for maintaining clean branch structure with separate leaf branches for AI work and core branches for human work.
context: fork
agent: general-purpose
user-invocable: true
---

# Branch Manager

## Overview

Manage Git branches systematically throughout the development lifecycle to improve development efficiency. This skill enforces a structured branching strategy with clear separation between AI-driven leaf components and human-managed core architecture, ensuring proper integration through develop branch before production deployment.

## When to Use This Skill

Use this skill in these scenarios:

1. **Before starting any coding work** - Create appropriate branch for the task
2. **After completing a task** - Merge successful work or delete failed branches
3. **When user explicitly requests** - "브랜치 관리해줘" or similar commands
4. **After task-planner skill** - Automatically create branches based on planned tasks
5. **After memory-bank-updater skill** - Clean up branches and update project state

## Branch Structure

The repository follows this hierarchical branch structure:

```
main (production)
└── develop (integration branch)
    ├── feat-<feature-name>/leaf-<component-description>  (AI work)
    ├── feat-<feature-name>/leaf-<another-component>      (AI work)
    └── feat-<feature-name>/core-architecture             (Human work)
```

**Branch Types:**

- **main**: Production-ready code, protected branch
- **develop**: Integration branch for testing before production
- **feat-<name>/leaf-***: AI-driven component work (UI, API, utilities)
- **feat-<name>/core-***: Human-managed architecture and critical systems

**Additional branch type prefixes** (when applicable):
- **bugfix-<name>/leaf-***: Bug fixes for specific components
- **hotfix-<name>/leaf-***: Critical production fixes
- **refactor-<name>/leaf-***: Code refactoring work

## Workflow

### 1. Before Starting Work (Branch Creation)

When beginning any task, create an appropriate branch following these steps:

**Step 1: Worktree Detection and Conflict Check**

Before creating a branch, check for existing worktrees and potential conflicts:

```bash
# Check if current directory is a worktree
if [ -f .git ]; then
    echo "Running in worktree"
else
    echo "Running in main repository"
fi

# List all existing worktrees
git worktree list

# Check for worktrees directory in main repo
if [ -d .git/worktrees ]; then
    echo "Active worktrees detected:"
    ls -la .git/worktrees/
else
    echo "No active worktrees"
fi
```

**Step 2: Create Worktree (If Needed)**

If another session is detected or to prevent conflicts, create a new worktree:

```bash
# Generate unique session ID
SESSION_ID="session-$(date +%s)"

# Construct worktree path
MAIN_REPO=$(pwd)
WORKTREE_PATH="../worktrees/${SESSION_ID}/project"

# Determine branch name first (see Step 4-6)
BRANCH_NAME="feat-<feature-name>/leaf-<component-description>"

# Create worktree with new branch based on develop
git worktree add -b "${BRANCH_NAME}" "${WORKTREE_PATH}" develop

# Verify creation
if [ $? -eq 0 ]; then
    echo "Worktree created successfully at: ${WORKTREE_PATH}"
    cd "${WORKTREE_PATH}"
    pwd
    git branch --show-current
else
    echo "Failed to create worktree"
    exit 1
fi
```

**Note**: If no conflicts exist and you're in the main repository, you can proceed with standard branch creation (Steps 3-7).

**Step 3: Determine feature name**
- Extract or derive a concise feature name from the task description
- Use lowercase with hyphens (e.g., "button-feature", "user-authentication")
- Keep it 2-4 words maximum

**Step 4: Identify branch type**
- **AI work on components**: Use `leaf-` prefix (UI, API endpoints, utilities)
- **Human architecture work**: Use `core-` prefix (system design, critical infrastructure)
- **Default for AI**: Always use `leaf-` unless explicitly specified as core work

**Step 5: Create descriptive component name**
- Describe what component/aspect is being worked on
- Examples: `leaf-ui-button`, `leaf-api-integration`, `core-architecture`

**Step 6: Execute branch creation (Standard Mode)**

If not using worktree, create branch in main repository:

```bash
# Ensure on develop branch
git checkout develop
git pull origin develop

# Create and switch to new branch
git checkout -b feat-<feature-name>/leaf-<component-description>

# Example:
git checkout -b feat-button-feature/leaf-ui-component
```

**Step 7: Verify branch creation**
```bash
git branch --show-current
```

### 2. During Work

**Branch Awareness:**
- Always check current branch before making changes: `git branch --show-current`
- Ensure working on correct branch for the task type (leaf vs core)
- Keep commits focused on the branch's specific component

**Commit Practices:**
- Make regular commits with clear messages
- Follow conventional commit format: `feat-`, `fix:`, `refactor:`, etc.
- Keep commits atomic and related to the component

### 3. After Task Completion

Determine success or failure of the task, then take appropriate action:

#### Success Path: Merge to Develop

**Step 1: Prepare for merge**
```bash
# Ensure all changes are committed
git status

# Update develop branch
git checkout develop
git pull origin develop

# Return to feature branch
git checkout feat-<feature-name>/leaf-<component>
```

**Step 2: Merge into develop**
```bash
# Merge develop into feature branch (resolve conflicts if any)
git merge develop

# Switch to develop and merge feature
git checkout develop
git merge --no-ff feat-<feature-name>/leaf-<component>
```

**Step 3: Test in develop**
- Run tests if available
- Verify functionality
- Check for integration issues

**Step 4: Clean up branch (optional)**
```bash
# Delete local branch after successful merge
git branch -d feat-<feature-name>/leaf-<component>

# Delete remote branch if pushed
git push origin --delete feat-<feature-name>/leaf-<component>
```

#### Failure Path: Delete Branch

If the task failed or changes are not needed:

```bash
# Switch to develop branch
git checkout develop

# Delete local branch (use -D for force delete with uncommitted changes)
git branch -D feat-<feature-name>/leaf-<component>

# Delete remote branch if it was pushed
git push origin --delete feat-<feature-name>/leaf-<component>
```

### 4. Worktree Management

Git worktrees allow multiple working directories from a single repository, enabling parallel work without conflicts. This section describes worktree operations for the branch-manager skill.

#### 4.1 Understanding Worktrees

**Directory Structure:**
```
project-root/                          # Main repository
├── .git/                              # Git directory
│   └── worktrees/                     # Worktree metadata
│       └── session-<timestamp>/       # Session-specific metadata
├── plugins/                           # Source code
└── ...

../worktrees/                          # Worktrees parent directory
├── session-1735564800/                # Session directory
│   └── project/                       # Worktree checkout
│       ├── .git                       # Worktree git file (not directory)
│       ├── plugins/                   # Source code
│       └── ...
└── session-1735564900/                # Another session
    └── project/
```

**Key Concepts:**
- **Main Repository**: Original repository with `.git` directory
- **Worktree**: Additional working directory linked to main repository
- **Session ID**: Unique identifier for each worktree session (`session-<timestamp>`)
- **Worktree Path**: Location where worktree is checked out

#### 4.2 When to Use Worktrees

Use worktrees in these scenarios:

1. **Multiple AI Sessions**: When multiple Claude instances work simultaneously
2. **Branch Conflicts**: When target branch is already checked out elsewhere
3. **Parallel Features**: When working on multiple independent features
4. **Testing Isolation**: When testing different branches without switching

**Worktree vs Standard Branching:**

| Scenario | Use Worktree | Use Standard Branch |
|----------|--------------|---------------------|
| Single session | No | Yes |
| Multiple sessions | Yes | No |
| Branch already checked out | Yes | No |
| Simple feature work | No | Yes |
| Parallel testing | Yes | No |

#### 4.3 Worktree Detection

Check current environment before starting work:

```bash
# Detect if running in worktree
if [ -f .git ]; then
    echo "Current directory is a worktree"
    # Extract main repository path
    MAIN_REPO=$(git worktree list --porcelain | head -2 | tail -1 | cut -d' ' -f2)
    echo "Main repository: $MAIN_REPO"
else
    echo "Current directory is main repository"
fi

# List all active worktrees
echo "Active worktrees:"
git worktree list

# Check for specific branch conflicts
TARGET_BRANCH="feat-example/leaf-component"
if git worktree list | grep -q "$TARGET_BRANCH"; then
    echo "Warning: Branch $TARGET_BRANCH is already checked out in another worktree"
fi
```

#### 4.4 Creating Worktrees

**Basic Creation:**

```bash
# Generate session ID
SESSION_ID="session-$(date +%s)"

# Define paths
WORKTREE_PATH="../worktrees/${SESSION_ID}/project"
BRANCH_NAME="feat-example/leaf-component"
BASE_BRANCH="develop"

# Create worktree with new branch
git worktree add -b "${BRANCH_NAME}" "${WORKTREE_PATH}" "${BASE_BRANCH}"

# Navigate to worktree
cd "${WORKTREE_PATH}"

# Verify
pwd
git branch --show-current
git status
```

**With Existing Branch:**

```bash
# Create worktree from existing branch (without -b flag)
git worktree add "${WORKTREE_PATH}" "${EXISTING_BRANCH}"
```

**Error Handling:**

```bash
# Check if worktrees directory exists, create if needed
WORKTREE_BASE="../worktrees"
if [ ! -d "$WORKTREE_BASE" ]; then
    mkdir -p "$WORKTREE_BASE"
    echo "Created worktrees directory: $WORKTREE_BASE"
fi

# Verify creation success
if [ $? -eq 0 ]; then
    echo "Worktree created successfully"
else
    echo "Failed to create worktree. Check error message above."
    exit 1
fi
```

#### 4.5 Working in Worktrees

**Standard Operations:**

All git commands work normally in worktrees:

```bash
# Regular git operations
git status
git add .
git commit -m "feat: implement feature"
git push origin <branch-name>

# Branch operations
git checkout <another-branch>  # Works if branch not used elsewhere
git merge develop

# View all worktrees from any location
git worktree list
```

**Limitations:**

- Cannot checkout a branch that's checked out in another worktree
- Shared refs (tags, remotes) affect all worktrees
- Some git hooks may need adjustment for worktree paths

#### 4.6 Cleaning Up Worktrees

**After Task Completion:**

```bash
# Step 1: Ensure all changes are committed or stashed
git status

# Step 2: Return to main repository
MAIN_REPO=$(git worktree list --porcelain | head -2 | tail -1 | cut -d' ' -f2)
cd "$MAIN_REPO"

# Step 3: Remove worktree
WORKTREE_PATH="../worktrees/session-1735564800/project"
git worktree remove "$WORKTREE_PATH"

# Step 4: Verify removal
git worktree list

# Step 5: Optional - Clean up session directory if empty
SESSION_DIR=$(dirname "$WORKTREE_PATH")
if [ -d "$SESSION_DIR" ] && [ -z "$(ls -A $SESSION_DIR)" ]; then
    rmdir "$SESSION_DIR"
    echo "Cleaned up empty session directory"
fi
```

**Force Removal (With Uncommitted Changes):**

```bash
# Force remove worktree (discards uncommitted changes)
git worktree remove --force "$WORKTREE_PATH"
```

**Cleanup Stale Worktrees:**

```bash
# Prune stale administrative files
git worktree prune

# List and manually remove stale worktrees
git worktree list
# Manually delete directories if needed
rm -rf ../worktrees/session-<old-timestamp>
```

#### 4.7 Troubleshooting

**Problem: "fatal: '<path>' is already a registered worktree"**

Solution:
```bash
# Remove the worktree entry first
git worktree remove <path>
# Or prune if already deleted
git worktree prune
```

**Problem: "fatal: '<branch>' is already checked out at '<path>'"**

Solution:
```bash
# Either switch to a different branch name
# Or remove the existing worktree first
git worktree remove <existing-path>
```

**Problem: "fatal: '<path>' already exists"**

Solution:
```bash
# Use a different session ID or remove the directory
rm -rf <path>
# Or use a new session ID
SESSION_ID="session-$(date +%s)"
```

**Problem: Worktree path still exists after removal**

Solution:
```bash
# Manually remove directory and prune
rm -rf <worktree-path>
git worktree prune
```

#### 4.8 Best Practices

1. **Session Naming**: Use timestamp-based session IDs for uniqueness
2. **Cleanup Promptly**: Remove worktrees after completing tasks
3. **Check Before Create**: Always detect existing worktrees first
4. **Commit Before Remove**: Ensure changes are committed or stashed
5. **Consistent Paths**: Keep worktrees in `../worktrees/` directory
6. **Main Repo First**: Return to main repo before removing worktrees
7. **Regular Pruning**: Run `git worktree prune` periodically

#### 4.9 Integration with Branch-Manager Workflow

**Automatic Detection:**

The branch-manager skill automatically:
1. Detects if running in worktree or main repository
2. Checks for branch conflicts with existing worktrees
3. Creates worktrees when conflicts are detected
4. Cleans up worktrees after successful merges

**Manual Control:**

You can control worktree behavior by:
- Skipping worktree creation if no conflicts exist
- Manually creating worktrees for parallel work
- Choosing when to clean up worktrees

### 5. Integration to Main (Production)

**Only after thorough testing in develop:**

```bash
# Ensure on develop and up to date
git checkout develop
git pull origin develop

# Merge to main
git checkout main
git pull origin main
git merge --no-ff develop

# Tag release if needed
git tag -a v1.0.0 -m "Release version 1.0.0"

# Push to remote
git push origin main
git push origin --tags
```

## Branch Naming Conventions

Follow these conventions strictly for consistency:

### Format Pattern
```
<type>-<feature-name>/<work-type>-<component-description>
```

### Components

**Type prefix:**
- `feat-` - New features (most common)
- `bugfix:` - Bug fixes
- `hotfix:` - Critical production fixes
- `refactor:` - Code refactoring

**Feature name:**
- Lowercase with hyphens
- 2-4 words maximum
- Descriptive of the overall feature
- Examples: `user-auth`, `dashboard-ui`, `payment-integration`

**Work type:**
- `leaf-` - AI-driven component work
- `core-` - Human-managed architecture

**Component description:**
- Specific component being worked on
- Examples: `ui-button`, `api-endpoint`, `data-layer`, `architecture`

### Valid Examples

```
feat-user-auth/leaf-login-form
feat-user-auth/leaf-api-integration
feat-user-auth/core-architecture
bugfix:header/leaf-responsive-layout
hotfix:security/core-authentication
refactor:database/leaf-query-optimization
```

## Common Scenarios

### Scenario 1: Adding a Button to Page

User request: "작업중인 페이지에 버튼을 추가하고 싶어 계획을 수립해줘"

**Workflow:**
1. Task-planner skill creates plan
2. **Branch-manager**: Create branch → `feat-button-feature/leaf-ui-component`
3. Implement button functionality
4. Test and verify
5. **Branch-manager**: Merge to develop
6. Memory-bank-updater: Document changes

### Scenario 2: Multiple Component Feature

User request: "Build dashboard with charts and data fetching"

**Workflow:**
1. Task-planner creates plan with multiple components
2. **Branch-manager**: Create branches:
   - `feat-dashboard/leaf-chart-component`
   - `feat-dashboard/leaf-data-fetching`
   - `feat-dashboard/core-architecture` (if human handles this)
3. Work on each component in respective branch
4. **Branch-manager**: Merge each leaf branch to develop sequentially
5. Test integration in develop
6. Memory-bank-updater: Document completion

### Scenario 3: Failed Task Cleanup

User request: "The API integration didn't work, let's try a different approach"

**Workflow:**
1. Current branch: `feat-api-integration/leaf-endpoint`
2. **Branch-manager**: Delete failed branch
3. Task-planner: Create new plan
4. **Branch-manager**: Create new branch with revised approach
5. Continue work

## Git Command Reference

Quick reference for common branch and worktree operations (see `references/git-workflow.md` for detailed examples):

### Branch Operations

```bash
# Branch creation
git checkout -b <branch-name>

# Branch switching
git checkout <branch-name>

# View current branch
git branch --show-current

# List all branches
git branch -a

# Merge branch
git merge <branch-name>

# Delete local branch
git branch -d <branch-name>    # Safe delete
git branch -D <branch-name>    # Force delete

# Delete remote branch
git push origin --delete <branch-name>

# Update from remote
git pull origin <branch-name>

# Check status
git status
```

### Worktree Operations

```bash
# Create worktree with new branch
git worktree add -b <branch-name> <path> <base-branch>

# Create worktree from existing branch
git worktree add <path> <existing-branch>

# List all worktrees
git worktree list
git worktree list --porcelain    # Machine-readable format

# Remove worktree
git worktree remove <path>
git worktree remove --force <path>    # Force removal

# Clean up stale worktree metadata
git worktree prune

# Lock/unlock worktree
git worktree lock <path>
git worktree unlock <path>

# Detect if current directory is worktree
test -f .git && echo "Worktree" || echo "Main repo"
```

## Integration with Other Skills

### With task-planner
- After task-planner creates task breakdown, automatically create appropriate branches
- Map task components to leaf branches
- Create core branch if architecture work identified

### With memory-bank-updater
- After successful merge, trigger memory-bank-updater to document changes
- Include branch information in project history
- Update active context with completed features

## Important Notes

- **Always work on feature branches**, never commit directly to develop or main
- **Keep branch names concise** but descriptive enough to understand purpose
- **Delete branches after merging** to keep repository clean
- **Test in develop branch** before merging to main
- **Use leaf branches for AI work** to maintain clear separation
- **Protect main and develop branches** with repository settings if possible

## Resources

### references/
- `git-workflow.md`: Detailed Git workflow examples and conflict resolution
- `branch-strategy.md`: In-depth explanation of branching strategy and rationale
