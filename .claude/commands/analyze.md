---
description: EDA 및 통계 분석 워크플로우 실행. 데이터 탐색, 통계 검정, 시각화를 수행합니다.
---

# 데이터 분석 실행

## 관련 스킬 (Skills)

아래 스킬들의 문서를 참조하여 최적의 방법론과 코드 패턴을 활용하세요:

| 스킬 | 용도 | 호출 방법 |
|------|------|-----------|
| `data-science:statsmodels` | 통계 모델링, 가설 검정, 회귀분석 | `Skill: "data-science:statsmodels"` |
| `data-science:seaborn` | 통계적 시각화, 분포 플롯, 상관관계 히트맵 | `Skill: "data-science:seaborn"` |
| `data-science:matplotlib` | 기본 시각화, 커스텀 플롯, 출판용 그래프 | `Skill: "data-science:matplotlib"` |

---

## 워크플로우

아래 단계를 **순서대로** 실행하세요:

**1단계: 데이터 개요 분석**
```
Task 도구 사용: subagent_type: "data-science:data-scientist"
prompt: "데이터셋 개요 분석:
- 데이터 형태 (행, 열 수)
- 각 컬럼의 데이터 타입
- 결측치 현황 (컬럼별 결측률)
- 기술 통계량 (평균, 중앙값, 표준편차, 사분위수)
- 고유값 분포

📚 참조 스킬: pandas 기본 기능 활용"
```

**2단계: 시각화 생성** (1단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:data-visualization-specialist"
prompt: "다음 시각화 생성:
- 수치형 변수 분포 (히스토그램)
- 범주형 변수 빈도 (바 차트)
- 변수 간 상관관계 (히트맵)
- 타겟 변수 분포
- 이상치 탐지 (박스플롯)

📚 필수 참조 스킬:
- 'data-science:seaborn' 스킬로 통계적 시각화 패턴 확인
- 'data-science:matplotlib' 스킬로 플롯 커스터마이징 방법 확인"
```

**3단계: 통계 검정** (2단계 완료 후, 필요시)
```
Task 도구 사용: subagent_type: "data-science:data-scientist"
prompt: "통계적 분석 수행:
- 그룹 간 차이 검정 (t-test, ANOVA)
- 범주형 변수 연관성 검정 (chi-square)
- 정규성 검정 (Shapiro-Wilk)
- 상관관계 유의성 검정

📚 필수 참조 스킬: 'data-science:statsmodels' 스킬로 통계 검정 방법론과 코드 패턴 확인
- OLS, GLM, 가설 검정 등 statsmodels 레퍼런스 활용"
```

**4단계: 인사이트 정리** (3단계 완료 후)
```
Task 도구 사용: subagent_type: "data-science:data-scientist"
prompt: "분석 결과를 바탕으로:
- 주요 발견사항 요약
- 데이터 품질 이슈 식별
- 모델링을 위한 권장사항
- 추가 분석 필요 영역"
```

**5단계: 결과 기록** (4단계 완료 후)
```
Skill 도구 사용: skill: "common:memory-bank-updater"
```

---

## 중요 규칙

⚠️ **스킬 활용 필수**:
- 시각화 작업 전 반드시 `seaborn` 또는 `matplotlib` 스킬을 Skill 도구로 호출하여 최신 패턴 확인
- 통계 검정 시 `statsmodels` 스킬을 Skill 도구로 호출하여 적절한 검정 방법 선택

⚠️ **일반 규칙**:
- 모든 시각화는 저장하고 경로 기록
- 통계 검정 시 유의수준(α) 명시
- 발견된 인사이트는 .serena/memories/insights.md에 기록
