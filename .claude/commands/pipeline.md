---
description: 전체 ML 파이프라인 워크플로우 실행. 데이터 정제부터 모델 평가까지 전체 과정을 순차적으로 진행합니다.
---

# ML Pipeline 실행

## 관련 스킬 (Skills)

각 단계에서 아래 스킬들의 문서를 참조하여 최적의 방법론과 코드 패턴을 활용하세요:

| 단계 | 관련 스킬 | 호출 방법 |
|------|-----------|-----------|
| EDA | `statsmodels`, `seaborn`, `matplotlib` | `Skill: "data-science:statsmodels"` 등 |
| 전처리/특성 | `scikit-learn` | `Skill: "data-science:scikit-learn"` |
| 모델 학습 | `scikit-learn` | `Skill: "data-science:scikit-learn"` |
| 모델 평가 | `scikit-learn`, `shap`, `seaborn` | `Skill: "data-science:shap"` 등 |

**전체 스킬 목록:**
- `data-science:scikit-learn` - ML 알고리즘, 전처리, 파이프라인
- `data-science:statsmodels` - 통계 검정, 회귀분석
- `data-science:shap` - 모델 해석
- `data-science:seaborn` - 통계 시각화
- `data-science:matplotlib` - 기본 시각화

---

## 워크플로우

아래 단계를 **순서대로** 실행하세요:

**1단계: 계획 수립**
```
Skill 도구 사용: skill: "data-science:ds-task-planner"
```

**2단계: 데이터 탐색 (EDA)** (1단계 완료 후)
```
Task 도구 사용 (병렬):
- subagent_type: "data-science:data-scientist"
  prompt: "데이터셋 개요 분석: 형태, 데이터 타입, 결측치, 기술 통계량 파악"
- subagent_type: "data-science:data-visualization-specialist"
  prompt: "수치형 변수 분포, 범주형 변수 빈도, 변수 간 상관관계 시각화

  📚 필수 참조 스킬:
  - 'data-science:seaborn' 스킬로 pairplot, heatmap, distplot 패턴 확인
  - 'data-science:matplotlib' 스킬로 기본 플롯 커스터마이징 확인"
```

**3단계: 데이터 정제** (2단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:data-cleaning-specialist"
prompt: "결측치 처리, 이상치 탐지 및 처리, 데이터 타입 최적화

📚 참조 스킬: 'data-science:scikit-learn' 스킬로 imputation 패턴 확인
- SimpleImputer, KNNImputer, IterativeImputer 활용"
```

**4단계: 특성 엔지니어링** (3단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:feature-engineering-specialist"
prompt: "특성 생성, 인코딩, 스케일링, 필요시 차원 축소

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 전처리 패턴 확인
- preprocessing: StandardScaler, OneHotEncoder, LabelEncoder
- feature_selection: RFE, SelectKBest, SelectFromModel
- Pipeline, ColumnTransformer 활용"
```

**5단계: 모델 학습** (4단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:ml-modeling-specialist"
prompt: "베이스라인 모델 학습, 교차검증, 하이퍼파라미터 튜닝

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 모델링 패턴 확인
- 분류: RandomForestClassifier, GradientBoostingClassifier, LogisticRegression
- 회귀: RandomForestRegressor, GradientBoostingRegressor, Ridge/Lasso
- model_selection: GridSearchCV, RandomizedSearchCV, cross_val_score"
```

**6단계: 모델 평가** (5단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:model-evaluation-specialist"
prompt: "성능 메트릭 계산, 혼동행렬, 특성 중요도 분석

📚 필수 참조 스킬:
- 'data-science:scikit-learn' 스킬로 평가 메트릭 확인 (metrics 모듈)
- 'data-science:shap' 스킬로 모델 해석 확인 (TreeExplainer, beeswarm plot)
- 'data-science:seaborn' 스킬로 혼동행렬 히트맵 시각화"
```

**7단계: 결과 기록** (6단계 완료 후)
```
Skill 도구 사용: skill: "common:memory-bank-updater"
```

**각 단계가 완료되면 다음 단계로 진행하세요.**

---

## 중요 규칙

⚠️ **스킬 활용 필수**:
- 각 단계 시작 전 관련 스킬을 Skill 도구로 호출하여 최신 패턴 및 베스트 프랙티스 확인
- 특히 `scikit-learn` 스킬은 전처리, 모델링, 평가 전 단계에서 반드시 참조

⚠️ **일반 규칙**:
- 모든 코드베이스 작업은 LSP + 기본 도구(Read, Write, Edit, Glob, Grep, Bash) 사용
- 실험 결과는 반드시 .serena/memories에 기록
- 각 단계 완료 시 진행 상황 보고
