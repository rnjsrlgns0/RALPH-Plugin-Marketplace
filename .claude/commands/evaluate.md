---
description: 모델 평가 워크플로우 실행. 성능 메트릭 계산, 오류 분석, 비즈니스 영향 평가를 수행합니다.
---

# 모델 평가 실행

## 관련 스킬 (Skills)

아래 스킬들의 문서를 참조하여 최적의 방법론과 코드 패턴을 활용하세요:

| 스킬 | 용도 | 호출 방법 |
|------|------|-----------|
| `data-science:scikit-learn` | 평가 메트릭, 교차검증, 학습곡선 | `Skill: "data-science:scikit-learn"` |
| `data-science:shap` | 모델 해석, 오류 분석, 특성 기여도 | `Skill: "data-science:shap"` |
| `data-science:seaborn` | 혼동행렬 히트맵, 분포 비교 | `Skill: "data-science:seaborn"` |
| `data-science:matplotlib` | ROC 곡선, 잔차 플롯, 학습 곡선 | `Skill: "data-science:matplotlib"` |

---

## 워크플로우

아래 단계를 **순서대로** 실행하세요:

**1단계: 테스트 셋 성능 평가**
```
Task 도구 사용: subagent_type: "data-science:model-evaluation-specialist"
prompt: "테스트 셋에서 모델 성능 평가:

분류 모델인 경우:
- Accuracy, Precision, Recall, F1-Score
- AUC-ROC, AUC-PR
- 혼동행렬 (Confusion Matrix)
- 클래스별 성능 분석

회귀 모델인 경우:
- RMSE, MAE, MAPE
- R² Score
- 잔차 분석
- 예측 vs 실제 플롯

📚 필수 참조 스킬: 'data-science:scikit-learn' 스킬로 평가 메트릭 확인
- metrics 모듈: classification_report, confusion_matrix, roc_auc_score
- metrics 모듈: mean_squared_error, mean_absolute_error, r2_score"
```

**2단계: 오류 분석** (1단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:model-evaluation-specialist"
prompt: "오류 분석:
- 오분류/예측 오류 샘플 분석
- 오류 패턴 식별
- 특정 그룹에서 성능 저하 여부 확인
- 개선 가능 영역 파악

📚 필수 참조 스킬: 'data-science:shap' 스킬로 오류 분석 방법 확인
- 오분류 샘플의 SHAP waterfall plot으로 원인 분석
- 코호트별 SHAP bar plot 비교로 편향 탐지"
```

**3단계: 결과 시각화** (2단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:data-visualization-specialist"
prompt: "평가 결과 시각화:
- 혼동행렬 히트맵
- ROC 곡선 (분류)
- 잔차 플롯 (회귀)
- 학습 곡선 (훈련/검증 성능)
- 특성 중요도 바 차트

📚 필수 참조 스킬:
- 'data-science:seaborn' 스킬로 히트맵, 분포 플롯 패턴 확인
- 'data-science:matplotlib' 스킬로 ROC 곡선, 학습 곡선 패턴 확인
- 'data-science:shap' 스킬로 SHAP 시각화 (beeswarm, bar, scatter) 확인"
```

**4단계: 비즈니스 영향 분석** (3단계 완료 후, 필요시)
```
Task 도구 사용: subagent_type: "data-science:data-scientist"
prompt: "비즈니스 관점 분석:
- 모델 성능의 비즈니스 의미
- 예상 비용/이익 분석
- 임계값 최적화 (정밀도 vs 재현율 트레이드오프)
- 모델 배포 권장사항

📚 참조 스킬: 'data-science:scikit-learn' 스킬에서 precision_recall_curve, threshold 최적화 패턴 확인"
```

**5단계: 평가 보고서 작성** (4단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:model-evaluation-specialist"
prompt: "최종 평가 보고서 작성:
- 모델 성능 요약
- 강점 및 약점
- 개선 권장사항
- 배포 준비 상태 판단"
```

**6단계: 결과 기록** (5단계 완료 후)
```
Skill 도구 사용: skill: "common:memory-bank-updater"
```

---

## 중요 규칙

⚠️ **스킬 활용 필수**:
- 성능 평가 전 반드시 `scikit-learn` 스킬을 Skill 도구로 호출하여 적절한 메트릭 선택
- 오류 분석 시 `shap` 스킬을 Skill 도구로 호출하여 오분류 원인 분석
- 시각화 전 `seaborn`, `matplotlib` 스킬을 Skill 도구로 호출하여 플롯 패턴 확인

⚠️ **일반 규칙**:
- 테스트 셋은 최종 평가에만 사용 (데이터 누수 방지)
- 모든 메트릭과 시각화 저장
- 비즈니스 맥락에서 성능 해석
- 결과는 .serena/memories/experiments.md에 기록
