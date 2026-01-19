---
description: RALPH Planning Mode - specs/ 분석 후 IMPLEMENTATION_PLAN.md 생성
---

# RALPH Planning Mode 실행

`specs/` 디렉토리를 분석하여 `IMPLEMENTATION_PLAN.md`를 생성합니다.

## 실행 단계

### 1. 환경 확인

먼저 필요한 파일들이 존재하는지 확인하세요:
- `specs/` 디렉토리
- `AGENTS.md` 파일

없으면 템플릿에서 복사하도록 안내하세요:
```bash
cp -r .claude/skills/ralph/templates/* ./
```

### 2. PROMPT_plan.md 지침 따르기

`PROMPT_plan.md`의 Planning Mode 지침을 로드하고 따르세요.

### 3. specs/ 분석

모든 spec 파일을 읽고:
- 각 요구사항의 범위 파악
- 기술적 영향 분석
- 의존성 그래프 생성

### 4. 코드베이스 검색

```bash
# TODO 검색
grep -r "TODO" src/

# Placeholder 검색
grep -r "placeholder\|stub\|not implemented" src/
```

### 5. IMPLEMENTATION_PLAN.md 생성

다음 구조로 작성:

```markdown
# Implementation Plan

## ULTIMATE GOAL
[목표 정의]

## Status: In Progress

## Tasks

### Phase 1: [이름]
- [ ] Task 1.1: [설명]
  - Dependencies: None
  - Files: [파일 목록]
  - Validation: [검증 방법]
```

## 중요 규칙

- **구현하지 않음**: 이 모드에서는 코드를 작성하지 않습니다
- **검색 먼저**: 가정하기 전에 코드베이스를 검색합니다
- **완전한 계획**: 모든 spec이 작업으로 변환되어야 합니다

## 다음 단계

계획 수립 후 `/ralph-build`를 실행하여 구현을 시작하세요.
