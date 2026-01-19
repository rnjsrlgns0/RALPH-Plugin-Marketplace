---
description: 모델 학습 워크플로우 실행. 특성 준비, 모델 선택, 학습, 하이퍼파라미터 튜닝을 수행합니다.
---

# 모델 학습 실행

## 관련 스킬 (Skills)

아래 스킬들의 문서를 참조하여 최적의 방법론과 코드 패턴을 활용하세요:

| 스킬 | 용도 | 호출 방법 |
|------|------|-----------|
| `data-science:scikit-learn` | ML 알고리즘, 전처리, 파이프라인, 교차검증, 튜닝 | `Skill: "data-science:scikit-learn"` |
| `data-science:shap` | 모델 해석, 특성 중요도, SHAP 시각화 | `Skill: "data-science:shap"` |
| `data-science:matplotlib` | 학습 곡선, 성능 시각화 | `Skill: "data-science:matplotlib"` |
| `data-science:umap-learn` | 차원 축소, 임베딩 시각화 | `Skill: "data-science:umap-learn"` |

---

## 워크플로우

아래 단계를 **순서대로** 실행하세요:

**1단계: 특성 준비**
```
Task 도구 사용: subagent_type: "data-science:feature-engineering-specialist"
prompt: "모델 학습을 위한 특성 준비:
- 범주형 변수 인코딩 (원-핫, 타겟, 레이블)
- 수치형 변수 스케일링 (StandardScaler, MinMaxScaler)
- 필요시 새로운 특성 생성
- 특성 선택 (상관관계, 중요도 기반)
- 훈련/검증/테스트 분할

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 전처리 패턴 확인
- preprocessing 모듈: StandardScaler, OneHotEncoder, SimpleImputer
- feature_selection 모듈: RFE, SelectKBest, SelectFromModel
- Pipeline, ColumnTransformer 패턴 활용"
```

**2단계: 베이스라인 모델 학습** (1단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:ml-modeling-specialist"
prompt: "베이스라인 모델 학습:
- 문제 유형에 맞는 기본 모델 선택
- 기본 하이퍼파라미터로 학습
- 5-fold 교차검증 수행
- 베이스라인 성능 기록

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 모델 선택 가이드 확인
- 분류: LogisticRegression, RandomForestClassifier, GradientBoostingClassifier
- 회귀: LinearRegression, RandomForestRegressor, GradientBoostingRegressor
- cross_val_score, StratifiedKFold 활용"
```

**3단계: 모델 비교** (2단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:ml-modeling-specialist"
prompt: "여러 모델 비교:
- 3-5개 후보 모델 학습 (예: RF, XGBoost, LightGBM)
- 동일 조건에서 교차검증
- 성능, 훈련시간, 추론시간 비교
- 최적 후보 모델 선택

📚 참조 스킬: 'data-science:scikit-learn' 스킬에서 앙상블 메서드 패턴 확인"
```

**4단계: 하이퍼파라미터 튜닝** (3단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:ml-modeling-specialist"
prompt: "선택된 모델 하이퍼파라미터 튜닝:
- GridSearchCV 또는 RandomizedSearchCV 사용
- 탐색 범위 정의
- 최적 파라미터 탐색
- 최종 모델 학습 및 저장

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 튜닝 패턴 확인
- model_selection 모듈: GridSearchCV, RandomizedSearchCV, HalvingGridSearchCV
- 파이프라인 내 하이퍼파라미터 튜닝 패턴"
```

**5단계: 모델 해석** (4단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:model-evaluation-specialist"
prompt: "모델 해석:
- 특성 중요도 분석
- SHAP 값 계산 및 시각화
- 부분 의존성 플롯 (필요시)
- 주요 예측 요인 파악

📚 필수 참조 스킬: 'data-science:shap' 스킬로 모델 해석 방법 확인
- TreeExplainer: 트리 기반 모델용 (XGBoost, LightGBM, RF)
- Waterfall plot: 개별 예측 설명
- Beeswarm plot: 전역 특성 중요도
- Scatter plot: 특성-예측 관계"
```

**6단계: 결과 기록** (5단계 완료 후)
```
Skill 도구 사용: skill: "common:memory-bank-updater"
```

---

## 중요 규칙

⚠️ **스킬 활용 필수**:
- 모델 학습/튜닝 전 반드시 `scikit-learn` 스킬을 Skill 도구로 호출하여 최신 패턴 확인
- 모델 해석 시 반드시 `shap` 스킬을 Skill 도구로 호출하여 적절한 Explainer 선택

⚠️ **일반 규칙**:
- 랜덤 시드 고정하여 재현성 확보
- 모든 하이퍼파라미터 기록
- 최종 모델 파일 저장 및 경로 기록
- 훈련/검증 성능 비교로 과적합 모니터링
