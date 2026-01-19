---
description: RALPH 전체 루프 - Planning + Building 자동화 실행
---

# RALPH 전체 루프 실행

Planning → Building을 자동으로 반복합니다.

## 사용법

```
/ralph-loop           # 무한 루프
/ralph-loop 10        # 최대 10회 반복
/ralph-loop plan      # Planning 모드만 실행
```

## 옵션 1: Claude Code 내부 루프

Claude Code 세션 내에서 직접 루프를 실행합니다:

1. `/ralph-plan` 실행 (Planning)
2. `IMPLEMENTATION_PLAN.md` 확인
3. `/ralph-build` 반복 실행 (Building)
4. 모든 작업 완료까지 반복

## 옵션 2: loop.sh 외부 스크립트

터미널에서 `loop.sh`를 실행하여 자동화합니다.

**설정:**
```bash
# 템플릿 복사
cp .claude/skills/ralph/templates/loop.sh ./loop.sh
chmod +x loop.sh
```

**실행:**
```bash
# Build 모드
./loop.sh

# 최대 20회
./loop.sh 20

# Plan 모드
./loop.sh plan
```

## 루프 중단

```bash
# Stop 파일 생성으로 중단
touch .ralph-stop
```

## 완료 조건

루프는 다음 경우 자동 종료:
1. `IMPLEMENTATION_PLAN.md`의 모든 작업이 `[x]`
2. `.ralph-stop` 파일 감지
3. 최대 반복 횟수 도달
4. 연속 3회 동일 오류 발생

## 환경 변수

```bash
CLAUDE_MODEL=opus ./loop.sh           # Opus 모델 사용
CLAUDE_FLAGS="--verbose" ./loop.sh    # 상세 로깅
LOG_DIR=./my-logs ./loop.sh           # 커스텀 로그 디렉토리
```
