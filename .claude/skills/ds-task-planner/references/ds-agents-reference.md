# 데이터 사이언스 에이전트 레퍼런스

## 개요

data-science 플러그인의 6개 전문 에이전트에 대한 상세 가이드입니다.

---

## 1. data-scientist

### 역할
- 탐색적 데이터 분석(EDA) 수행
- 통계적 분석 및 가설 검정
- 데이터 인사이트 도출
- ML 프로젝트 전체 조율

### 적합한 작업
- 데이터셋 개요 분석 (형태, 타입, 결측치)
- 기술 통계량 계산
- 상관관계 분석
- 가설 검정 (t-test, chi-square 등)
- 초기 패턴 탐색

### 사용 스킬
- `statsmodels`: 통계 모델링
- `scikit-learn`: 기본 분석
- `EDA`: 탐색적 데이터 분석

### 예시 프롬프트
```
데이터셋 개요 분석: 형태, 데이터 타입, 결측치 현황, 기술 통계량을 파악하세요.
```

---

## 2. data-cleaning-specialist

### 역할
- 결측치 처리 (삭제, 대체)
- 이상치 탐지 및 처리
- 데이터 타입 변환
- 중복 제거
- 데이터 품질 검증

### 적합한 작업
- 결측치 분석 및 대체 전략 수립
- IQR/Z-score 기반 이상치 탐지
- 데이터 타입 최적화
- 범주형 변수 정리
- 데이터 일관성 검증

### 사용 스킬
- `scikit-learn` (preprocessing)

### 예시 프롬프트
```
결측치가 20% 이상인 컬럼은 삭제하고, 나머지는 중앙값으로 대체하세요. 
IQR 방법으로 이상치를 탐지하고 캡핑 처리하세요.
```

---

## 3. data-visualization-specialist

### 역할
- 차트 및 그래프 생성
- 대시보드 구성
- 시각화 보고서 작성
- 인터랙티브 시각화

### 적합한 작업
- 분포 시각화 (히스토그램, 박스플롯)
- 관계 시각화 (산점도, 히트맵)
- 시계열 시각화 (라인 차트)
- 범주형 시각화 (바 차트, 파이 차트)
- 모델 결과 시각화 (혼동행렬, ROC 곡선)

### 사용 스킬
- `matplotlib`: 기본 플로팅
- `seaborn`: 통계 시각화
- `networkx`: 네트워크 그래프

### 예시 프롬프트
```
수치형 변수들의 분포를 히스토그램으로, 변수 간 상관관계를 히트맵으로 시각화하세요.
```

---

## 4. feature-engineering-specialist

### 역할
- 새로운 특성 생성
- 범주형 변수 인코딩
- 수치형 변수 스케일링
- 다항 특성 생성
- 특성 선택 및 차원 축소

### 적합한 작업
- 시간 특성 추출 (년, 월, 요일 등)
- 집계 특성 생성 (그룹별 통계)
- 원-핫 인코딩, 타겟 인코딩
- StandardScaler, MinMaxScaler 적용
- PCA, UMAP 차원 축소
- 특성 중요도 기반 선택

### 사용 스킬
- `scikit-learn`: 전처리, 특성 선택
- `umap-learn`: 차원 축소
- `sympy`: 수학적 특성 생성

### 예시 프롬프트
```
날짜 컬럼에서 년, 월, 요일, 주말 여부 특성을 추출하세요.
범주형 변수는 원-핫 인코딩, 수치형 변수는 StandardScaler로 스케일링하세요.
```

---

## 5. ml-modeling-specialist

### 역할
- 모델 선택 및 비교
- 모델 학습 및 검증
- 하이퍼파라미터 튜닝
- 앙상블 모델 구축
- 교차 검증

### 적합한 작업
- 베이스라인 모델 학습
- GridSearchCV/RandomizedSearchCV 튜닝
- 앙상블 (Bagging, Boosting, Stacking)
- 교차 검증 수행
- 모델 저장 및 로드

### 사용 스킬
- `scikit-learn`: 전통적 ML
- `pytorch-lightning`: 딥러닝
- `stable-baselines3`: 강화학습
- `aeon`: 시계열 ML

### 예시 프롬프트
```
Random Forest, XGBoost, LightGBM 모델을 학습하고 5-fold 교차검증으로 비교하세요.
가장 성능이 좋은 모델에 대해 GridSearchCV로 하이퍼파라미터 튜닝을 수행하세요.
```

---

## 6. model-evaluation-specialist

### 역할
- 성능 메트릭 계산
- 혼동행렬 분석
- ROC/PR 곡선 생성
- SHAP 기반 모델 해석
- 비즈니스 영향 분석

### 적합한 작업
- 분류 메트릭 (Accuracy, Precision, Recall, F1)
- 회귀 메트릭 (RMSE, MAE, R²)
- 혼동행렬 시각화
- 특성 중요도 분석
- SHAP 값 계산 및 시각화
- 학습 곡선 분석

### 사용 스킬
- `scikit-learn`: 메트릭 계산
- `shap`: 모델 해석

### 예시 프롬프트
```
테스트 셋에서 Accuracy, Precision, Recall, F1-Score, AUC-ROC를 계산하세요.
SHAP 분석으로 상위 10개 중요 특성을 시각화하세요.
```

---

## 에이전트 협업 패턴

### 패턴 1: 표준 ML 파이프라인

```
data-scientist (EDA) → data-cleaning-specialist (정제) 
→ feature-engineering-specialist (특성 공학) 
→ ml-modeling-specialist (모델링) 
→ model-evaluation-specialist (평가)
```

### 패턴 2: 반복적 개선

```
model-evaluation-specialist (평가 결과)
       ↓
feature-engineering-specialist (특성 개선)
       ↓
ml-modeling-specialist (재학습)
       ↓
model-evaluation-specialist (재평가)
```

### 패턴 3: 병렬 모델 비교

```
ml-modeling-specialist (Random Forest)  ─┐
ml-modeling-specialist (XGBoost)        ─┼→ model-evaluation-specialist (비교)
ml-modeling-specialist (Neural Network) ─┘
```

---

## 에이전트 선택 의사결정 트리

```
작업이 무엇인가?
├── 데이터 이해/탐색 → data-scientist
├── 데이터 품질 문제 해결 → data-cleaning-specialist
├── 시각화 필요 → data-visualization-specialist
├── 특성 생성/변환 → feature-engineering-specialist
├── 모델 학습/튜닝 → ml-modeling-specialist
└── 성능 평가/해석 → model-evaluation-specialist
```
