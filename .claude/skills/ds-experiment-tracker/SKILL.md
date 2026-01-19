---
name: ds-experiment-tracker
description: ML 실험 관리 및 비교 스킬. 실험 설정 로깅, 하이퍼파라미터 추적, 모델 성능 비교, 최적 모델 선택을 지원합니다. 여러 실험을 체계적으로 관리하고 비교 분석할 때 사용하세요.
license: Apache 2.0
context: fork
agent: development:model-evaluation-specialist
user-invocable: true
---

# DS Experiment Tracker (ML 실험 추적)

## 개요

ML 실험을 체계적으로 관리하고 비교하는 스킬입니다. 실험 설정, 하이퍼파라미터, 성능 메트릭을 추적하여 최적의 모델을 선택할 수 있도록 지원합니다.

## 사용 시점

1. **새로운 실험 시작 시**: 실험 설정 및 목표 기록
2. **하이퍼파라미터 튜닝 중**: 각 시도의 파라미터와 결과 추적
3. **모델 비교 필요 시**: 여러 모델/실험의 성능 비교
4. **최적 모델 선택 시**: 실험 결과 기반 의사결정

---

## 실험 추적 워크플로우

### 📍 Step 1: 실험 등록

새로운 실험을 시작할 때 다음 정보를 기록합니다:

```markdown
## 실험 등록

### 기본 정보
- **실험 ID**: EXP-[YYYYMMDD]-[번호]
- **실험명**: [실험 목적을 나타내는 이름]
- **시작 일시**: [YYYY-MM-DD HH:MM]
- **목적**: [이 실험이 검증하려는 가설]

### 데이터셋
- **데이터셋명**: [사용 데이터셋]
- **버전**: [데이터셋 버전]
- **크기**: [샘플 수]
- **분할**: 훈련 [X]% / 검증 [Y]% / 테스트 [Z]%

### 모델 설정
- **모델 유형**: [알고리즘명]
- **기본 하이퍼파라미터**: [초기 설정값]
```

---

### 📍 Step 2: 하이퍼파라미터 추적

각 실험 시도의 하이퍼파라미터를 기록합니다:

```markdown
## 하이퍼파라미터 로그

### Trial 1
| 파라미터 | 값 |
|---------|-----|
| learning_rate | 0.01 |
| n_estimators | 100 |
| max_depth | 10 |
| min_samples_split | 2 |

### Trial 2
| 파라미터 | 값 |
|---------|-----|
| learning_rate | 0.001 |
| n_estimators | 200 |
| max_depth | 15 |
| min_samples_split | 5 |
```

---

### 📍 Step 3: 성능 메트릭 기록

각 시도의 성능을 기록합니다:

```markdown
## 성능 메트릭 로그

| Trial | Accuracy | Precision | Recall | F1-Score | AUC-ROC | 훈련시간 |
|-------|----------|-----------|--------|----------|---------|---------|
| 1 | 0.85 | 0.83 | 0.87 | 0.85 | 0.91 | 45s |
| 2 | 0.88 | 0.86 | 0.89 | 0.87 | 0.93 | 120s |
| 3 | 0.87 | 0.85 | 0.88 | 0.86 | 0.92 | 90s |
```

---

### 📍 Step 4: 실험 비교 분석

여러 실험을 비교하여 최적 설정을 찾습니다:

```markdown
## 실험 비교

### 성능 순위 (F1-Score 기준)
1. **Trial 2**: F1=0.87 (learning_rate=0.001, n_estimators=200)
2. **Trial 3**: F1=0.86 (learning_rate=0.005, n_estimators=150)
3. **Trial 1**: F1=0.85 (learning_rate=0.01, n_estimators=100)

### 트레이드오프 분석
- **성능 vs 훈련시간**: Trial 2가 최고 성능이나 훈련시간 2.7배 증가
- **과적합 여부**: Trial 2의 훈련/검증 성능 차이가 가장 작음

### 최종 선택
- **선택된 Trial**: Trial 2
- **선택 근거**: 최고 F1-Score, 과적합 없음
```

---

### 📍 Step 5: 실험 결과 저장

실험 결과를 .serena/memories에 저장합니다:

**Memory 도구 (serena mcp):**
- `mcp__plugin_common_serena-mcp__write_memory` - 실험 결과 저장
- `mcp__plugin_common_serena-mcp__read_memory` - 이전 실험 참조
- `mcp__plugin_common_serena-mcp__list_memories` - 메모리 목록 조회

**저장 위치:**
- `experiments.md`: 모든 실험의 상세 기록
- `models.md`: 최종 선택된 모델 정보
- `progress.md`: 실험 완료 요약

---

## 실험 비교 템플릿

### 단일 모델 하이퍼파라미터 비교

```markdown
# 실험 비교: [모델명] 하이퍼파라미터 튜닝

## 실험 개요
- **목적**: [모델명]의 최적 하이퍼파라미터 탐색
- **기간**: [시작일] ~ [종료일]
- **총 시도 횟수**: [N]회

## 결과 요약

| 순위 | Trial | F1-Score | 핵심 파라미터 |
|------|-------|----------|-------------|
| 1 | Trial X | 0.XX | param1=val1, param2=val2 |
| 2 | Trial Y | 0.XX | param1=val1, param2=val2 |

## 최적 설정
```python
best_params = {
    'param1': value1,
    'param2': value2,
    ...
}
```

## 다음 단계
- [ ] 최적 모델로 테스트 셋 평가
- [ ] 모델 저장 및 배포 준비
```

### 다중 모델 비교

```markdown
# 실험 비교: 모델 알고리즘 비교

## 비교 대상 모델
1. Random Forest
2. XGBoost
3. LightGBM
4. Neural Network

## 성능 비교

| 모델 | Accuracy | F1-Score | AUC-ROC | 훈련시간 | 추론시간 |
|------|----------|----------|---------|---------|---------|
| Random Forest | 0.85 | 0.84 | 0.91 | 30s | 5ms |
| XGBoost | 0.88 | 0.87 | 0.93 | 45s | 3ms |
| LightGBM | 0.87 | 0.86 | 0.92 | 25s | 2ms |
| Neural Network | 0.86 | 0.85 | 0.91 | 300s | 10ms |

## 분석
- **최고 성능**: XGBoost (F1=0.87)
- **최고 효율**: LightGBM (성능 대비 훈련시간 최적)
- **추론 속도**: LightGBM (2ms)

## 권장 모델
- **프로덕션용**: LightGBM (성능과 속도 균형)
- **최고 성능 필요 시**: XGBoost
```

---

## 도구 사용

### Memory 도구 (serena mcp)

#### 실험 기록 읽기
```
mcp__plugin_common_serena-mcp__read_memory(memory_file_name="experiments")
```

#### 실험 결과 저장
```
mcp__plugin_common_serena-mcp__write_memory(
    memory_file_name="experiments",
    content="[실험 결과 내용]"
)
```

#### 메모리 목록 확인
```
mcp__plugin_common_serena-mcp__list_memories()
```

### 코드베이스 작업 도구
코드베이스 작업 시 LSP + 기본 도구를 사용합니다:

- `Read` - 파일 읽기
- `Write` - 파일 생성
- `Edit` - 파일 수정
- `Glob` - 파일 검색
- `Grep` - 패턴 검색
- `Bash` - 스크립트 실행
- `LSP` - 코드 심볼 탐색

---

## 모범 사례

### 1. 일관된 실험 ID 사용
- 형식: `EXP-YYYYMMDD-NNN`
- 예: `EXP-20251216-001`

### 2. 재현성 확보
- 랜덤 시드 항상 기록
- 데이터셋 버전 명시
- 전처리 파이프라인 문서화

### 3. 공정한 비교
- 동일한 데이터 분할 사용
- 동일한 평가 메트릭 적용
- 교차 검증으로 안정적인 결과 확보

### 4. 실패한 실험도 기록
- 실패 원인 분석
- 향후 참고를 위한 교훈 기록

---

## 참고 자료

### references/
- `experiment-tracking-guide.md`: 실험 추적 상세 가이드
