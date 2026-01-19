# RALPH Skill

RALPH (Rapid Autonomous Loop for Production Hardening) - Claude Code의 자율 개발 루프를 구조화하는 스킬입니다.

## 개요

RALPH는 요구사항 정의 → 계획 수립 → 구현 실행의 3단계 위상을 통해 체계적인 자율 개발을 지원합니다.

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   specs/        │ => │   PLANNING      │ => │   BUILDING      │
│   요구사항 정의  │    │   계획 수립      │    │   구현 실행      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 사용 조건

이 스킬은 다음 상황에서 사용됩니다:
- 사용자가 `/ralph-plan`, `/ralph-build`, `/ralph-loop` 커맨드를 실행할 때
- 자율 개발 루프가 필요한 복잡한 프로젝트 구현 시
- 요구사항 기반 체계적 개발이 필요할 때

## 제공 기능

### 1. Planning Mode (`/ralph-plan`)
- `specs/` 디렉토리의 요구사항 분석
- `IMPLEMENTATION_PLAN.md` 자동 생성
- 의존성 파악 및 작업 순서 결정
- 누락된 요구사항 식별

### 2. Building Mode (`/ralph-build`)
- `IMPLEMENTATION_PLAN.md` 기반 순차 구현
- 백프레셔 메커니즘 (테스트 실패 시 커밋 차단)
- 자동 검증 및 커밋
- 진행 상황 추적

### 3. Loop Mode (`/ralph-loop`)
- Planning → Building 전체 자동화
- `loop.sh` 스크립트 실행
- 완료 조건 자동 감지

## 핵심 파일

| 파일 | 용도 |
|------|------|
| `loop.sh` | 외부 루프 제어 스크립트 |
| `PROMPT_plan.md` | Planning 모드 시스템 프롬프트 |
| `PROMPT_build.md` | Building 모드 시스템 프롬프트 |
| `AGENTS.md` | 프로젝트별 설정 (빌드/검증 명령어) |
| `IMPLEMENTATION_PLAN.md` | 구현 계획 (Planning 출력물) |
| `specs/` | 요구사항 명세 디렉토리 |

## 백프레셔 메커니즘

```
구현 → 테스트 실행 → 실패 시 수정 강제
                   → 성공 시 커밋 허용
```

`AGENTS.md`에서 검증 명령어를 커스터마이징:
```bash
# Tests
npm test

# Typecheck
npm run typecheck

# Lint
npm run lint
```

## 설정 방법

1. 프로젝트 루트에 템플릿 파일 복사:
   ```bash
   cp -r templates/* ./
   ```

2. `AGENTS.md` 수정하여 프로젝트별 설정 적용

3. `specs/` 디렉토리에 요구사항 명세 작성

4. `/ralph-plan`으로 계획 수립 후 `/ralph-build`로 구현

## 참고

- [How to RALPH](https://github.com/ghuntley/how-to-ralph-wiggum)
- 병렬 Subagent 전략: 검색 작업에는 최대 10개 Sonnet, 복잡한 추론에는 Opus + ultrathink

## 버전

- 버전: 1.0.0
- 호환: Claude Code 0.2.x+
