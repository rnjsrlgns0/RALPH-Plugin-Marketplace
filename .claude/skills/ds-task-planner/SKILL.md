---
name: ds-task-planner
description: 데이터 사이언스 작업 계획 수립 스킬. 사용자가 ML/분석 프로젝트 계획을 요청할 때 사용합니다 (예 "분석 계획 세워줘", "ML 파이프라인 계획해줘"). 문제 유형을 식별하고, 적절한 데이터 사이언스 에이전트를 할당하며, 병렬 실행 계획을 수립합니다.
license: Apache 2.0
context: fork
agent: development:task-planner
user-invocable: true
---

# DS Task Planner (데이터 사이언스 작업 계획)

## 개요

- ML/데이터 분석 프로젝트를 위한 계획을 수립합니다.
- 문제 유형(분류, 회귀, 클러스터링, 시계열 등)을 식별합니다.
- 적절한 데이터 사이언스 에이전트를 작업에 할당합니다.
- .serena/memories 컨텍스트를 참고합니다.
- 코드베이스 작업 시 LSP + 기본 도구(Read, Write, Edit, Glob, Grep, Bash)를 사용합니다.

---

## ⚠️ 중요: 모든 단계 필수 수행

**계획을 수립할 때 아래의 모든 8단계를 반드시 순서대로 수행해야 합니다.**
각 단계를 완료할 때마다 **명시적으로 해당 단계의 결과를 출력**하세요.
**이해가 안되거나 변경이 필요한 사항**에 대해서는 반드시 **사용자의 피드백을 요청한 후 반영**하세요.

---

## 계획 수립 워크플로우

### 📍 Step 1: .serena/memories에서 컨텍스트 수집 (필수)

**⚠️ 이 단계를 건너뛰지 마세요!**

계획을 생성하기 전에 반드시 .serena/memories 폴더에서 관련 프로젝트 컨텍스트를 확인하세요:

**필수 작업:**
1. `mcp__plugin_common_serena-mcp__list_memories` 도구를 사용하여 사용 가능한 메모리 확인
2. `mcp__plugin_common_serena-mcp__read_memory` 도구를 사용하여 관련 메모리 읽기:
   - 이전 실험 및 결과
   - 데이터셋 정보
   - 사용 중인 기술 스택
   - 알려진 문제 또는 제약사항

**참고**: memory 관련 도구만 serena mcp를 사용합니다.

**출력 형식:**
```markdown
## Step 1 완료: .serena/memories 컨텍스트

### 읽은 메모리:
- [메모리 이름 1]: [핵심 내용 요약]
- [메모리 이름 2]: [핵심 내용 요약]

### 데이터 사이언스 컨텍스트 요약:
[이전 실험, 데이터셋 정보, 모델 성능 등 핵심 정보]
```

---

### 📍 Step 2: 문제 유형 및 요구사항 분석 (필수)

사용자의 요청을 분석하여 ML/분석 문제 유형을 식별하세요:

**필수 작업:**
1. 문제 유형 식별:
   - **분류(Classification)**: 범주 예측
   - **회귀(Regression)**: 연속 값 예측
   - **클러스터링(Clustering)**: 그룹화
   - **시계열(Time Series)**: 시간 기반 예측
   - **이상 탐지(Anomaly Detection)**: 이상치 식별
   - **추천 시스템(Recommendation)**: 항목 추천
   - **NLP**: 텍스트 분석
   - **컴퓨터 비전**: 이미지/비디오 분석
2. 사용자 요구사항 나열
3. 데이터 요구사항 파악
4. 성능 목표 확인

**출력 형식:**
```markdown
## Step 2 완료: 문제 유형 및 요구사항 분석

### 문제 유형:
- **주요 유형**: [분류/회귀/클러스터링 등]
- **세부 유형**: [이진 분류, 다중 분류 등]

### 사용자 요구사항:
1. [명시적 요구사항 1]
2. [명시적 요구사항 2]

### 데이터 요구사항:
- **데이터 소스**: [데이터 위치/형식]
- **특성(Features)**: [예상 특성]
- **타겟(Target)**: [예측 대상]

### 성능 목표:
- [정확도/F1-Score 등 목표 메트릭]
```

---

### 📍 Step 3: ML 파이프라인 단계 분해 (필수)

ML 프로젝트를 표준 파이프라인 단계로 분해하세요:

**표준 ML 파이프라인:**
1. **데이터 수집 및 탐색** (EDA)
2. **데이터 정제** (결측치, 이상치 처리)
3. **특성 엔지니어링** (특성 생성, 변환, 선택)
4. **모델 학습** (모델 선택, 훈련, 튜닝)
5. **모델 평가** (성능 검증, 해석)
6. **결과 문서화** (실험 기록)

**출력 형식:**
```markdown
## Step 3 완료: ML 파이프라인 분해

### 파이프라인 단계:
1. **데이터 탐색 (EDA)**
   - 설명: [상세 설명]
   - 의존성: 없음

2. **데이터 정제**
   - 설명: [상세 설명]
   - 의존성: 단계 1

3. **특성 엔지니어링**
   - 설명: [상세 설명]
   - 의존성: 단계 2

4. **모델 학습**
   - 설명: [상세 설명]
   - 의존성: 단계 3

5. **모델 평가**
   - 설명: [상세 설명]
   - 의존성: 단계 4
```

---

### 📍 Step 4: 데이터 사이언스 에이전트 할당 (필수)

**⚠️ 각 단계에 반드시 적절한 에이전트를 할당하세요!**

**사용 가능한 데이터 사이언스 에이전트:**
- `data-scientist`: EDA, 통계 분석, 가설 검정, 전체 분석 조율
- `data-cleaning-specialist`: 결측치 처리, 이상치 탐지, 데이터 검증, 타입 변환
- `data-visualization-specialist`: 차트 생성, 대시보드, 시각화 보고서
- `feature-engineering-specialist`: 특성 생성, 인코딩, 스케일링, 차원 축소
- `ml-modeling-specialist`: 모델 선택, 학습, 하이퍼파라미터 튜닝, 앙상블
- `model-evaluation-specialist`: 성능 메트릭, 혼동행렬, SHAP 분석, 모델 해석

**에이전트 선택 가이드:**
```
작업 유형 → 권장 에이전트
---
데이터 탐색/통계 분석 → data-scientist
결측치/이상치 처리 → data-cleaning-specialist
시각화/차트 생성 → data-visualization-specialist
특성 생성/변환 → feature-engineering-specialist
모델 학습/튜닝 → ml-modeling-specialist
성능 평가/해석 → model-evaluation-specialist
```

**출력 형식:**
```markdown
## Step 4 완료: 에이전트 할당

### 단계별 에이전트:
1. **데이터 탐색**: `data-scientist`, `data-visualization-specialist`
2. **데이터 정제**: `data-cleaning-specialist`
3. **특성 엔지니어링**: `feature-engineering-specialist`
4. **모델 학습**: `ml-modeling-specialist`
5. **모델 평가**: `model-evaluation-specialist`
```

---

### 📍 Step 5: 병렬 실행 계획 (필수)

**⚠️ 병렬 실행 가능한 모든 작업을 찾아 배치로 그룹화하세요!**

**필수 작업:**
1. 의존성이 없는 작업 그룹화
2. 실행 배치 생성

**출력 형식:**
```markdown
## Step 5 완료: 병렬 실행 계획

### Batch 1 (병렬 실행 - 독립 작업):
- 작업 1.1: 데이터 로드 및 기본 통계 - `data-scientist`
- 작업 1.2: 데이터 시각화 - `data-visualization-specialist`

### Batch 2 (순차 실행 - Batch 1 이후):
- 작업 2.1: 데이터 정제 - `data-cleaning-specialist`

### Batch 3 (순차 실행 - Batch 2 이후):
- 작업 3.1: 특성 엔지니어링 - `feature-engineering-specialist`

### Batch 4 (순차 실행 - Batch 3 이후):
- 작업 4.1: 모델 학습 - `ml-modeling-specialist`

### Batch 5 (순차 실행 - Batch 4 이후):
- 작업 5.1: 모델 평가 - `model-evaluation-specialist`
```

---

### 📍 Step 6: 도구 및 스킬 명시 (필수)

**⚠️ 각 단계에 사용할 도구와 스킬을 반드시 명시하세요!**

**데이터 사이언스 스킬 (선택적 사용):**
- `scikit-learn`: 전통적 ML 알고리즘
- `pytorch-lightning`: 딥러닝
- `matplotlib`, `seaborn`: 시각화
- `statsmodels`: 통계 모델링
- `shap`: 모델 해석
- `aeon`: 시계열 분석
- `umap-learn`: 차원 축소

**필수 도구:**
- `Read` - 데이터 파일 읽기
- `Write` - 결과 파일 생성
- `Bash` - Python 스크립트 실행
- `mcp__plugin_common_serena-mcp__write_memory` - 실험 결과 기록 (memory 도구)

**출력 형식:**
```markdown
## Step 6 완료: 도구 및 스킬 명시

### 단계별 도구/스킬:

#### 작업 1.1: 데이터 탐색
- **스킬**: `EDA`, `matplotlib`, `seaborn`
- **도구**: `Read`, `Bash`

#### 작업 2.1: 데이터 정제
- **스킬**: `scikit-learn` (preprocessing)
- **도구**: `Bash`

...
```

---

### 📍 Step 7: 최종 계획 문서 생성 (필수)

**⚠️ 아래 템플릿을 정확히 따라 계획을 작성하세요!**

**출력 형식:**
```markdown
## Step 7 완료: 최종 계획 문서

---

# ML 프로젝트 계획: [프로젝트 이름]

## 📋 컨텍스트 요약
[.serena/memories의 핵심 인사이트]

## 🎯 문제 정의
- **문제 유형**: [분류/회귀/클러스터링 등]
- **타겟 변수**: [예측 대상]
- **성능 목표**: [목표 메트릭]

## ✅ 사용자 요구사항
1. [명시적 요구사항 1]
2. [명시적 요구사항 2]

## 🛠️ 공통 도구 사용 규칙

### 1. 코드베이스 작업 시 (필수):
- **LSP + 기본 도구 사용**
- 주요 도구:
  - `Read` - 파일 읽기
  - `Write` - 파일 생성
  - `Bash` - 스크립트 실행
  - `LSP` - 코드 심볼 탐색 (documentSymbol, workspaceSymbol, findReferences)
  - `Edit` - 코드 수정
  - `Glob` - 파일 검색
  - `Grep` - 패턴 검색
- **Memory 도구** (serena mcp):
  - `mcp__plugin_common_serena-mcp__write_memory` - 결과 기록
  - `mcp__plugin_common_serena-mcp__read_memory` - 메모리 읽기
  - `mcp__plugin_common_serena-mcp__list_memories` - 메모리 목록

---

## 🚀 실행 전략

### Batch 1 (병렬 실행)
- **작업 1.1**: [설명]
  - **에이전트**: `[에이전트-이름]`
  - **스킬**: [사용할 스킬]
  - **의존성**: 없음

### Batch 2 (Batch 1 이후)
...

## ✔️ 검증 체크리스트
- [ ] 문제 유형 정확히 식별됨
- [ ] 모든 ML 파이프라인 단계 포함됨
- [ ] 적절한 에이전트 할당됨
- [ ] 성능 목표 명확함
```

---

### 📍 Step 8: .serena/memories 업데이트 (필수)

**⚠️ 계획을 .serena/memories에 저장하세요!**

**필수 작업:**
1. `mcp__plugin_common_serena-mcp__write_memory` 도구를 사용하여 계획 저장
2. 메모리 이름: `"plan-[프로젝트-이름]-[날짜]"`
3. activeContext.md, progress.md 업데이트

**출력 형식:**
```markdown
## Step 8 완료: .serena/memories 업데이트

✅ `mcp__plugin_common_serena-mcp__write_memory` 도구 사용하여 저장 완료
```

---

## 🚨 핵심 가이드라인

### 문제 유형별 권장 접근법

| 문제 유형 | 권장 모델 | 핵심 메트릭 |
|---------|---------|----------|
| 이진 분류 | Random Forest, XGBoost, Logistic Regression | Accuracy, F1, AUC-ROC |
| 다중 분류 | Random Forest, Neural Network | Accuracy, Macro F1 |
| 회귀 | Linear Regression, XGBoost, Neural Network | RMSE, MAE, R² |
| 클러스터링 | K-Means, DBSCAN, Hierarchical | Silhouette Score |
| 시계열 | ARIMA, Prophet, LSTM | MAE, RMSE, MAPE |
| 이상 탐지 | Isolation Forest, One-Class SVM | Precision, Recall |

### 데이터 사이언스 에이전트 협업 패턴

**표준 ML 파이프라인:**
```
data-scientist (EDA)
       ↓
data-cleaning-specialist (정제)
       ↓
feature-engineering-specialist (특성 공학)
       ↓
ml-modeling-specialist (모델 학습)
       ↓
model-evaluation-specialist (평가)
       ↓
data-visualization-specialist (결과 시각화)
```

### 병렬 실행 기회

1. **EDA 단계**: data-scientist와 data-visualization-specialist 병렬 실행
2. **모델 비교**: 여러 모델을 ml-modeling-specialist로 병렬 학습
3. **평가 단계**: 다양한 메트릭을 model-evaluation-specialist로 병렬 계산

---

## 참고 자료

### references/
- `ds-agents-reference.md`: 데이터 사이언스 에이전트 상세 가이드
- `ml-pipeline-guide.md`: ML 파이프라인 단계별 가이드
- `tools_reference.md`: LSP + 기본 도구 사용법
