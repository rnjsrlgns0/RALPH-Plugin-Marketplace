# ML 파이프라인 가이드

## 개요

표준 ML 파이프라인의 각 단계에 대한 상세 가이드입니다.

---

## 파이프라인 개요

```
데이터 수집 → EDA → 데이터 정제 → 특성 엔지니어링 → 모델 학습 → 모델 평가 → 배포
```

---

## 1. 데이터 수집 및 탐색 (EDA)

### 목적
- 데이터 구조 이해
- 데이터 품질 파악
- 초기 패턴 발견

### 주요 작업
1. **데이터 로드**
   ```python
   import pandas as pd
   df = pd.read_csv('data.csv')
   ```

2. **기본 정보 확인**
   ```python
   df.shape          # 행, 열 수
   df.dtypes         # 데이터 타입
   df.info()         # 전체 정보
   df.describe()     # 기술 통계
   ```

3. **결측치 확인**
   ```python
   df.isnull().sum()
   df.isnull().mean() * 100  # 결측률
   ```

4. **분포 확인**
   ```python
   df['column'].value_counts()  # 범주형
   df['column'].hist()          # 수치형
   ```

### 담당 에이전트
- `data-scientist`: 통계 분석
- `data-visualization-specialist`: 시각화

---

## 2. 데이터 정제

### 목적
- 결측치 처리
- 이상치 처리
- 데이터 품질 향상

### 결측치 처리 전략

| 상황 | 전략 |
|------|------|
| 결측률 < 5% | 평균/중앙값 대체 |
| 결측률 5-20% | KNN/반복적 대체 |
| 결측률 > 50% | 컬럼 삭제 검토 |
| MCAR | 삭제 가능 |
| MAR | 대체 권장 |
| MNAR | 도메인 지식 활용 |

### 이상치 처리 전략

| 방법 | 사용 시점 |
|------|---------|
| IQR | 일반적인 이상치 탐지 |
| Z-score | 정규분포 가정 시 |
| Isolation Forest | 고차원 데이터 |

### 담당 에이전트
- `data-cleaning-specialist`

---

## 3. 특성 엔지니어링

### 목적
- 예측력 높은 특성 생성
- 모델 성능 향상
- 데이터 표현력 증대

### 주요 기법

#### 특성 생성
```python
# 시간 특성
df['year'] = df['date'].dt.year
df['month'] = df['date'].dt.month
df['dayofweek'] = df['date'].dt.dayofweek
df['is_weekend'] = df['dayofweek'].isin([5, 6]).astype(int)

# 집계 특성
df['mean_by_group'] = df.groupby('group')['value'].transform('mean')
df['ratio_to_group_mean'] = df['value'] / df['mean_by_group']

# 상호작용 특성
df['feature_interaction'] = df['feature1'] * df['feature2']
```

#### 인코딩
| 방법 | 사용 시점 |
|------|---------|
| 원-핫 인코딩 | 카디널리티 낮은 범주형 |
| 레이블 인코딩 | 순서형 범주 |
| 타겟 인코딩 | 카디널리티 높은 범주형 |
| 빈도 인코딩 | 빈도 정보가 중요할 때 |

#### 스케일링
| 방법 | 사용 시점 |
|------|---------|
| StandardScaler | 정규분포 가정 |
| MinMaxScaler | 범위 제한 필요 |
| RobustScaler | 이상치 존재 시 |

### 담당 에이전트
- `feature-engineering-specialist`

---

## 4. 모델 학습

### 목적
- 최적 모델 선택
- 하이퍼파라미터 튜닝
- 과적합 방지

### 모델 선택 가이드

| 문제 유형 | 권장 모델 |
|---------|---------|
| 이진 분류 | Logistic Regression, RF, XGBoost |
| 다중 분류 | RF, XGBoost, Neural Network |
| 회귀 | Linear Regression, RF, XGBoost |
| 시계열 | ARIMA, Prophet, LSTM |
| 클러스터링 | K-Means, DBSCAN |

### 교차 검증
```python
from sklearn.model_selection import cross_val_score

scores = cross_val_score(model, X, y, cv=5, scoring='f1')
print(f"Mean F1: {scores.mean():.4f} (+/- {scores.std():.4f})")
```

### 하이퍼파라미터 튜닝
```python
from sklearn.model_selection import GridSearchCV

param_grid = {
    'n_estimators': [100, 200],
    'max_depth': [10, 20, None]
}

grid_search = GridSearchCV(model, param_grid, cv=5, scoring='f1')
grid_search.fit(X_train, y_train)
```

### 담당 에이전트
- `ml-modeling-specialist`

---

## 5. 모델 평가

### 목적
- 성능 측정
- 모델 해석
- 개선점 파악

### 분류 메트릭
```python
from sklearn.metrics import classification_report, confusion_matrix

print(classification_report(y_true, y_pred))
print(confusion_matrix(y_true, y_pred))
```

### 회귀 메트릭
```python
from sklearn.metrics import mean_squared_error, r2_score

rmse = mean_squared_error(y_true, y_pred, squared=False)
r2 = r2_score(y_true, y_pred)
```

### 모델 해석 (SHAP)
```python
import shap

explainer = shap.TreeExplainer(model)
shap_values = explainer.shap_values(X_test)
shap.summary_plot(shap_values, X_test)
```

### 담당 에이전트
- `model-evaluation-specialist`
- `data-visualization-specialist`

---

## 파이프라인 자동화 예시

```python
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.ensemble import RandomForestClassifier

pipeline = Pipeline([
    ('scaler', StandardScaler()),
    ('classifier', RandomForestClassifier())
])

pipeline.fit(X_train, y_train)
predictions = pipeline.predict(X_test)
```

---

## 체크리스트

### 데이터 준비
- [ ] 데이터 로드 및 형태 확인
- [ ] 결측치 분석 및 처리
- [ ] 이상치 분석 및 처리
- [ ] 데이터 타입 최적화

### 특성 엔지니어링
- [ ] 범주형 변수 인코딩
- [ ] 수치형 변수 스케일링
- [ ] 새로운 특성 생성
- [ ] 특성 선택

### 모델링
- [ ] 훈련/검증/테스트 분할
- [ ] 베이스라인 모델 학습
- [ ] 교차 검증 수행
- [ ] 하이퍼파라미터 튜닝
- [ ] 최종 모델 저장

### 평가
- [ ] 테스트 셋 성능 측정
- [ ] 혼동행렬/잔차 분석
- [ ] 특성 중요도 분석
- [ ] 결과 문서화
