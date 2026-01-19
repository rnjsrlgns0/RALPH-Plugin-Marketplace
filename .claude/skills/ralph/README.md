# RALPH Plugin

**Rapid Autonomous Loop for Production Hardening**

Claude Code의 자율 개발 루프를 구조화하는 플러그인입니다. 요구사항 정의 → 계획 수립 → 구현 실행의 3단계 위상을 통해 체계적인 개발을 지원합니다.

## 빠른 시작

### 1. 템플릿 복사

```bash
# 프로젝트 루트로 템플릿 파일 복사
cp -r .claude-plugin/plugins/ralph/templates/* ./
```

### 2. AGENTS.md 설정

프로젝트에 맞게 `AGENTS.md` 수정:

```bash
# 빌드 명령어
npm run build  # 또는 yarn, pnpm, make 등

# 검증 명령어
npm test
npm run typecheck
npm run lint
```

### 3. 요구사항 작성

`specs/` 디렉토리에 기능 명세 작성:

```markdown
# specs/user-auth.md

## 요구사항
사용자 인증 기능 구현

## 상세
- 로그인/로그아웃
- JWT 토큰 관리
- 세션 유지
```

### 4. RALPH 실행

```bash
# 계획 수립
/ralph-plan

# 구현 실행
/ralph-build

# 전체 루프 (선택)
/ralph-loop
```

## 커맨드

| 커맨드 | 설명 |
|--------|------|
| `/ralph-plan` | specs/ 분석 후 IMPLEMENTATION_PLAN.md 생성 |
| `/ralph-build` | 계획에 따라 순차 구현 (백프레셔 적용) |
| `/ralph-loop` | Planning + Building 전체 자동화 |

## 핵심 개념

### 3단계 위상

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   specs/        │ => │   PLANNING      │ => │   BUILDING      │
│   요구사항 정의  │    │   계획 수립      │    │   구현 실행      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### 백프레셔 메커니즘

테스트 실패 시 커밋을 차단하여 코드 품질을 보장합니다:

```
구현 → 테스트 실행 → 실패 시 수정 강제
                   → 성공 시만 커밋 허용
```

### 파일 구조

```
프로젝트 루트/
├── AGENTS.md                 # 프로젝트 설정
├── IMPLEMENTATION_PLAN.md    # 구현 계획 (자동 생성)
├── PROMPT_plan.md            # Planning 모드 프롬프트
├── PROMPT_build.md           # Building 모드 프롬프트
├── loop.sh                   # 외부 루프 스크립트
└── specs/                    # 요구사항 명세
    ├── README.md
    └── feature-name.md
```

## loop.sh 사용법

터미널에서 직접 루프 실행:

```bash
# 실행 권한 부여
chmod +x loop.sh

# Build 모드, 무한 반복
./loop.sh

# Build 모드, 최대 20회
./loop.sh 20

# Plan 모드
./loop.sh plan

# Plan 모드, 최대 5회
./loop.sh plan 5
```

### 환경 변수

```bash
# 모델 선택 (기본: sonnet)
CLAUDE_MODEL=opus ./loop.sh

# 커스텀 플래그
CLAUDE_FLAGS="--verbose" ./loop.sh

# 로그 디렉토리
LOG_DIR=./my-logs ./loop.sh
```

### 루프 중단

```bash
# Stop 파일 생성으로 중단
touch .ralph-stop
```

## AGENTS.md 설정

### 검증 명령어

프로젝트의 테스트/린트/타입체크 명령어 지정:

```markdown
## Validation

```bash
# Tests (필수)
npm test

# Typecheck
npm run typecheck

# Lint
npm run lint
```
```

### 커스텀 검증

```bash
# console.log 체크
grep -r "console.log" src/ && exit 1 || exit 0

# TODO 체크
! grep -r "TODO" src/
```

## 고급 기능

### Subagent 전략

복잡한 프로젝트에서 병렬 처리:

- **검색/분석**: 최대 10개 Sonnet subagents (병렬)
- **복잡한 추론**: Opus + "ultrathink" 키워드

### Spec 작성 가이드

`specs/` 디렉토리의 명세는 다음 구조 권장:

```markdown
# Feature Name

> Status: Approved
> Priority: High

## Overview
기능 설명

## Requirements
1. 시스템은 [요구사항]을 해야 한다
2. 사용자는 [기능]을 할 수 있어야 한다

## Acceptance Criteria
- [ ] 조건 1
- [ ] 조건 2
```

## 트러블슈팅

### 계획이 생성되지 않음
- `specs/` 디렉토리에 명세 파일이 있는지 확인
- `/ralph-plan` 재실행

### 빌드 루프가 멈추지 않음
- `IMPLEMENTATION_PLAN.md`의 작업이 제대로 체크되는지 확인
- `.ralph-stop` 파일 생성으로 강제 중단

### 검증 계속 실패
- `AGENTS.md`의 검증 명령어가 올바른지 확인
- 수동으로 테스트 실행하여 원인 파악

## 참고

- [How to RALPH (원본)](https://github.com/ghuntley/how-to-ralph-wiggum)
- [Claude Code 문서](https://docs.anthropic.com/claude-code)

## 버전

- 버전: 1.0.0
- 호환: Claude Code 0.2.x+
- 라이선스: MIT
