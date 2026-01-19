# Subagent 동적 조회 가이드

## 개요

서브에이전트 목록은 시스템에서 동적으로 제공됩니다. 정적 목록 대신 **Task 도구의 시스템 프롬프트**를 참조하세요.

## 서브에이전트 조회 및 할당 방법

### 1. 메인 에이전트에 subagent 목록 요청

Task 도구를 사용하여 메인 에이전트에게 사용 가능한 subagent 목록을 요청하세요:

```markdown
# 프롬프트 예시
Task 도구의 시스템 프롬프트에서 `Available agent types` 섹션을 확인하여
사용 가능한 모든 subagent_type과 description을 테이블 형식으로 반환해주세요.

출력 형식:
| subagent_type | description |
|---------------|-------------|
| ... | ... |
```

**반환 예시:**
| subagent_type | description |
|---------------|-------------|
| `development:backend-api-developer` | 서버 사이드 로직, REST API, 데이터베이스 작업 |
| `development:frontend-ui-developer` | UI 컴포넌트, 반응형 레이아웃, 스타일링 |
| `development:code-debugger` | 버그 식별, 분석 및 해결 |
| ... | ... |

### 2. 하위 작업에 맞는 subagent 할당

반환된 목록을 기반으로 현재 정의된 하위 작업에 적합한 subagent를 할당하세요:

```markdown
# 할당 예시
하위 작업 목록:
1. API 엔드포인트 생성 → `development:backend-api-developer`
2. React 컴포넌트 구현 → `development:frontend-ui-developer`
3. 버그 수정 → `development:code-debugger`
4. 코드베이스 구조 파악 → `Explore`
```

### 3. 서브에이전트 선택 원칙

1. **메인 에이전트에 목록 요청 우선**
   - Task 도구로 최신 subagent 목록과 description을 동적으로 조회
   - 하드코딩된 목록 대신 실시간 조회 결과 사용

2. **하위 작업 기반 할당**
   - 조회된 목록에서 각 하위 작업에 가장 적합한 subagent 선택
   - description을 참고하여 작업 유형과 매칭

3. **불확실한 경우 task-router 활용**
   - `development:task-router` 서브에이전트가 적절한 에이전트로 라우팅

4. **병렬 실행 최대화**
   - 독립 작업은 여러 에이전트에 동시 할당
   - 의존성 있는 작업은 순차 실행
