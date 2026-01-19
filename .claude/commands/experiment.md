---
description: 실험 관리 워크플로우 실행. 실험 설정, 추적, 비교, 최적 모델 선택을 지원합니다.
---

# 실험 관리 실행

## 관련 스킬 (Skills)

실험의 각 단계에서 아래 스킬들의 문서를 참조하여 최적의 방법론과 코드 패턴을 활용하세요:

| 스킬 | 용도 | 호출 방법 |
|------|------|-----------|
| `data-science:scikit-learn` | 모델 학습, 하이퍼파라미터 튜닝, 교차검증 | `Skill: "data-science:scikit-learn"` |
| `data-science:shap` | 모델 비교 해석, 특성 중요도 비교 | `Skill: "data-science:shap"` |
| `data-science:statsmodels` | 통계적 유의성 검정, 모델 비교 | `Skill: "data-science:statsmodels"` |
| `data-science:seaborn` | 실험 결과 시각화, 비교 플롯 | `Skill: "data-science:seaborn"` |
| `data-science:matplotlib` | 학습 곡선, 성능 비교 차트 | `Skill: "data-science:matplotlib"` |

---

## 워크플로우

아래 단계를 **순서대로** 실행하세요:

**1단계: 실험 설정**
```
Skill 도구 사용: skill: "data-science:ds-experiment-tracker"
```

**2단계: 실험 목표 정의**
```
Task 도구 사용: subagent_type: "data-science:data-scientist"
prompt: "실험 목표 정의:
- 실험 ID 부여 (EXP-YYYYMMDD-NNN)
- 검증하려는 가설 명시
- 성공 기준 정의
- 비교 대상 설정 (베이스라인, 이전 실험 등)"
```

**3단계: 실험 실행** (2단계 완료 후)

옵션 A: 하이퍼파라미터 튜닝 실험
```
Task 도구 사용: subagent_type: "data-science:ml-modeling-specialist"
prompt: "하이퍼파라미터 튜닝:
- 탐색할 파라미터 범위 정의
- GridSearchCV/RandomizedSearchCV 실행
- 각 시도의 파라미터와 성능 기록
- 최적 파라미터 식별

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 튜닝 패턴 확인
- model_selection: GridSearchCV, RandomizedSearchCV, HalvingGridSearchCV
- 파이프라인 내 하이퍼파라미터 접근 (estimator__param) 패턴"
```

옵션 B: 모델 비교 실험
```
Task 도구 사용 (병렬):
- subagent_type: "data-science:ml-modeling-specialist"
  prompt: "Random Forest 모델 학습 및 교차검증
  📚 참조: 'data-science:scikit-learn' 스킬 - RandomForestClassifier/Regressor 파라미터"
- subagent_type: "data-science:ml-modeling-specialist"
  prompt: "XGBoost 모델 학습 및 교차검증
  📚 참조: 'data-science:scikit-learn' 스킬 - GradientBoostingClassifier 또는 XGBoost 문서"
- subagent_type: "data-science:ml-modeling-specialist"
  prompt: "LightGBM 모델 학습 및 교차검증
  📚 참조: LightGBM 공식 문서 또는 scikit-learn 호환 API"
```

옵션 C: 특성 실험
```
Task 도구 사용: subagent_type: "data-science:feature-engineering-specialist"
prompt: "특성 셋 비교:
- 기본 특성 셋으로 모델 학습
- 새로운 특성 추가 후 학습
- 성능 차이 비교

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 특성 선택/변환 확인
- feature_selection: SelectKBest, RFE, SelectFromModel
- compose: ColumnTransformer
- SHAP으로 특성 기여도 비교 ('data-science:shap' 스킬)"
```

**4단계: 실험 결과 비교** (3단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:model-evaluation-specialist"
prompt: "실험 결과 비교 분석:
- 모든 시도의 성능 메트릭 정리
- 성능 순위 결정
- 통계적 유의성 검정 (필요시)
- 트레이드오프 분석 (성능 vs 복잡도 vs 시간)

📚 필수 참조 스킬:
- 'data-science:scikit-learn' 스킬로 교차검증 스코어 비교 패턴 확인
- 'data-science:statsmodels' 스킬로 paired t-test, Wilcoxon 검정 확인
- 'data-science:shap' 스킬로 모델 간 특성 중요도 비교 패턴 확인
- 'data-science:seaborn' 스킬로 비교 시각화 (bar plot, box plot)"
```

**5단계: 최적 설정 선택** (4단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:data-scientist"
prompt: "최적 설정 선택:
- 비교 결과 기반 최종 선택
- 선택 근거 문서화
- 최종 모델 재학습 및 저장
- 다음 실험 방향 제안

📚 참조 스킬: 'data-science:shap' 스킬로 최종 모델 해석 및 검증"
```

**6단계: 실험 결과 기록** (5단계 완료 후)
```
Skill 도구 사용: skill: "common:memory-bank-updater"

기록할 내용:
- experiments.md: 실험 상세 정보
- models.md: 최종 선택 모델
- insights.md: 발견된 인사이트
- progress.md: 실험 완료 요약
```

---

## 중요 규칙

⚠️ **스킬 활용 필수**:
- 모델 학습/튜닝 전 반드시 `scikit-learn` 스킬을 Skill 도구로 호출
- 모델 비교 시 `shap` 스킬로 특성 중요도 비교
- 통계적 유의성 검정 시 `statsmodels` 스킬 참조
- 결과 시각화 시 `seaborn`, `matplotlib` 스킬 활용

⚠️ **일반 규칙**:
- 모든 실험에 고유 ID 부여
- 랜덤 시드 고정으로 재현성 확보
- 실패한 실험도 기록 (교훈 포함)
- 이전 실험과의 비교 항상 포함
