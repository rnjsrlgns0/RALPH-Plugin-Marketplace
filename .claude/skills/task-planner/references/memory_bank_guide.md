# .serena/memories 핵심 가이드

## 개요

.serena/memories는 프로젝트 컨텍스트를 유지하는 지속적 저장소입니다.

**참고**: 기본 사용법은 SKILL.md Step 1 및 Step 8을 참조하세요.

## 메모리 파일 종류

| 파일명 | 용도 |
|--------|------|
| `projectBrief.md` | 프로젝트 개요 및 목표 |
| `progress.md` | 시간순 진행 기록 |
| `techContext.md` | 기술 스택 및 아키텍처 결정 |
| `dataflow.md` | 데이터 흐름 구조 |
| `activeContext.md` | 현재 작업 상황 |
| `plan-*.md` | 작업 계획 문서 |

## 네이밍 규칙

```
[category]-[topic]-[date].md

예시:
- plan-user-auth-2026-01-14.md
- architecture-decisions.md
- conventions-api.md
```

## 작업별 필요 메모리

| 작업 유형 | 읽어야 할 메모리 |
|-----------|------------------|
| API 개발 | techContext, projectBrief |
| 프론트엔드 | techContext, activeContext |
| 새 기능 계획 | projectBrief, progress, 관련 plan-* |
| 버그 수정 | progress, activeContext |

## 핵심 원칙

1. **읽기 우선**: 작업 전 항상 관련 메모리 확인
2. **간결한 업데이트**: 중복 없이 핵심 정보만 기록
3. **날짜 포함**: 시간 관련 문서에는 날짜 명시
4. **연결 유지**: 관련 메모리 간 참조 포함
