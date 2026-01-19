---
description: RALPH Building Mode - IMPLEMENTATION_PLAN.md 기반 순차 구현 (백프레셔 적용)
---

# RALPH Building Mode 실행

`IMPLEMENTATION_PLAN.md`의 작업을 순차적으로 구현합니다.

## 실행 단계

### 1. 계획 확인

```bash
cat IMPLEMENTATION_PLAN.md
cat AGENTS.md
```

`IMPLEMENTATION_PLAN.md`가 없으면 먼저 `/ralph-plan`을 실행하세요.

### 2. PROMPT_build.md 지침 따르기

`PROMPT_build.md`의 Building Mode 지침을 로드하고 따르세요.

### 3. 다음 작업 식별

첫 번째 미완료 작업(`- [ ]`) 찾기

### 4. 작업 구현

- 완전한 구현 (stub/placeholder 금지)
- 기존 코드 패턴 준수
- 에러 핸들링 포함

### 5. 검증 실행 (필수)

`AGENTS.md`의 명령어 실행:

```bash
# 테스트
npm test

# 타입체크
npm run typecheck

# 린트
npm run lint
```

### 6. 결과 처리

**모두 통과:**
- 작업 완료 표시: `- [ ]` → `- [x]`
- 커밋

**실패:**
- 코드 수정
- 검증 재실행
- 통과할 때까지 반복

## 백프레셔 규칙

1. **검증 실패 시 커밋 금지**
2. **3회 연속 실패 시 작업 블록 처리**
3. **블록된 작업은 건너뛰고 기록**

## 중요 규칙

- **완전한 구현만**: placeholder, TODO 금지
- **검증 필수**: 모든 변경 후 검증 실행
- **단일 소스**: 마이그레이션, 어댑터 없이 직접 변경
