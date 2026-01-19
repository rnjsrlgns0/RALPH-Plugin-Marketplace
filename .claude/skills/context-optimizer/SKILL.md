---
name: context-optimizer
description: /plan으로 생성된 계획 문서를 분석하여 프로젝트에 필요한 MCP 도구만 활성화하는 .claude/settings.json을 자동 생성합니다. 불필요한 MCP 도구를 컨텍스트에서 제외하여 토큰 사용량을 최적화합니다.
context: fork
agent: development:code-debugger
user-invocable: true
---

# Context Optimizer

## 개요
- `/plan` 스킬로 생성된 계획 문서를 분석하여 필요한 MCP 도구를 자동 결정
- 프로젝트 루트의 `.claude/settings.json`을 생성하여 불필요한 도구 제외
- MCP 도구 목록을 캐싱하여 반복 호출 방지
- 예상 토큰 절약량: 10k~50k tokens (프로젝트 유형에 따라)

---

## 트리거 조건
사용자가 다음과 같이 요청할 때 이 skill을 사용합니다:
- "컨텍스트 최적화해줘"
- "settings.json 생성해줘"
- "/optimize-context"
- "MCP 도구 정리해줘"

---

## 워크플로우

### Step 1: MCP 도구 캐시 확인

**필수 작업:**
1. `list_memories`로 `mcp-tools-cache` 메모리 존재 여부 확인
2. 캐시가 있으면 `read_memory`로 읽기
3. 캐시가 없거나 사용자가 업데이트 요청 시 Step 1-1로 이동

**캐시 유효성 판단:**
- 캐시 파일 상단의 `last_updated` 날짜 확인
- 30일 이상 지난 경우 업데이트 권장 (사용자에게 확인)
- 사용자가 "MCP 도구 목록 업데이트해줘"라고 요청하면 즉시 업데이트

**출력 (캐시 있는 경우):**
```markdown
## Step 1: MCP 도구 캐시 확인

✅ 캐시된 MCP 도구 목록을 찾았습니다.
- 마지막 업데이트: YYYY-MM-DD
- 총 도구 수: X개
- MCP 서버: Y개

캐시를 사용합니다. (업데이트가 필요하면 "MCP 도구 목록 업데이트해줘"라고 요청하세요)
```

---

### Step 1-1: MCP 도구 목록 수집 (캐시 없을 때만)

**필수 작업:**
1. 사용자에게 `/mcp` 명령어 실행 결과를 요청
2. 결과에서 `mcp__` 접두사가 붙은 모든 도구 이름과 토큰 수 추출
3. MCP 서버별로 도구 그룹화
4. `write_memory`로 `mcp-tools-cache` 메모리에 저장

**캐시 파일 형식 (`mcp-tools-cache.md`):**
```markdown
# MCP Tools Cache

last_updated: YYYY-MM-DD
total_tools: X
total_tokens: Xk

## playwright-mcp
| 도구 이름 | 토큰 |
|----------|------|
| mcp__plugin_development_playwright-mcp__browser_click | 760 |
| mcp__plugin_development_playwright-mcp__browser_navigate | 605 |
...

## jupyter-mcp
| 도구 이름 | 토큰 |
|----------|------|
| mcp__plugin_data-science_jupyter-mcp-server__execute_cell | 739 |
...

## serena-mcp
| 도구 이름 | 토큰 | 카테고리 |
|----------|------|---------|
| mcp__plugin_development_serena-mcp__write_memory | 672 | memory |
| mcp__plugin_development_serena-mcp__read_memory | 678 | memory |
| mcp__plugin_development_serena-mcp__find_symbol | 1600 | lsp |
| mcp__plugin_development_serena-mcp__read_file | 841 | file |
...
```

**출력:**
```markdown
## Step 1-1: MCP 도구 목록 수집 완료

### 수집된 MCP 서버:
| MCP 서버 | 도구 수 | 토큰 |
|----------|--------|------|
| playwright-mcp | 24개 | ~16k |
| jupyter-mcp | 13개 | ~9k |
| antv-chart-mcp | 27개 | ~33k |
| context7-mcp | 2개 | ~2k |
| serena-mcp | 22개 | ~17k |
...

✅ MCP 도구 목록을 캐시에 저장했습니다.
```

---

### Step 2: Plan 문서 분석

**필수 작업:**
1. `list_memories`로 .serena/memories 확인
2. 최신 plan 문서 (`plan-*` 패턴) 찾기
3. `read_memory`로 plan 문서 읽기
4. plan 문서가 없으면 수동 모드로 전환 (Step 2-1)

**추출할 정보:**
- 기술 스택 (React, FastAPI, Pandas 등)
- 할당된 서브에이전트
- 명시된 도구 요구사항

**출력:**
```markdown
## Step 2: Plan 문서 분석 완료

### 분석된 Plan 문서:
- 파일명: [plan-xxx.md]

### 감지된 기술 스택:
- [기술 1]
- [기술 2]

### 할당된 서브에이전트:
- [서브에이전트 1]
- [서브에이전트 2]
```

---

### Step 2-1: 수동 모드 (Plan 문서 없을 때)

**필수 작업:**
1. `AskUserQuestion`으로 프로젝트 유형 선택 요청
2. 선택된 유형에 따라 필요한 도구 결정

**프로젝트 유형별 필요 도구:**

| 프로젝트 유형 | 필요한 도구 카테고리 |
|-------------|-------------------|
| web-development | playwright 전체, context7 전체, serena(memory, file) |
| data-science | jupyter 전체, antv-chart 전체, context7 전체, serena(memory) |
| api-backend | context7 전체, serena(memory, file, lsp) |
| plugin-development | serena 전체, context7(선택적), mermaid |
| minimal | serena(memory만) |

---

### Step 3: 개별 도구 매핑

**필수 작업:**
1. 캐시된 MCP 도구 목록에서 필요한 도구만 선별
2. 각 MCP 서버 내에서 필요/불필요 도구를 개별적으로 분류
3. allow/deny 목록 생성

**도구 선별 규칙:**

#### serena-mcp 도구 분류:
| 카테고리 | 도구 | 필요한 프로젝트 유형 |
|---------|------|-------------------|
| memory | write_memory, read_memory, list_memories, delete_memory, edit_memory | 모든 프로젝트 |
| file | read_file, create_text_file, list_dir, find_file, replace_content, search_for_pattern | file 작업 필요 시 |
| lsp | get_symbols_overview, find_symbol, find_referencing_symbols, replace_symbol_body, insert_after_symbol, insert_before_symbol, rename_symbol | 코드 분석/편집 필요 시 |
| shell | execute_shell_command | 셸 명령 필요 시 |
| project | activate_project, get_current_config, check_onboarding_performed, onboarding | 프로젝트 관리 |
| thinking | think_about_* | 항상 포함 |

#### playwright-mcp 도구 분류:
| 카테고리 | 도구 | 필요한 작업 |
|---------|------|-----------|
| navigation | browser_navigate, browser_navigate_back, browser_tabs | 페이지 탐색 |
| interaction | browser_click, browser_type, browser_press_key, browser_hover, browser_drag, browser_select_option, browser_fill_form | 사용자 상호작용 |
| inspection | browser_snapshot, browser_take_screenshot, browser_console_messages, browser_network_requests | 디버깅/검사 |
| utility | browser_close, browser_resize, browser_wait_for, browser_handle_dialog, browser_file_upload, browser_evaluate, browser_install, browser_run_code | 유틸리티 |

#### jupyter-mcp 도구 분류:
| 카테고리 | 도구 | 필요한 작업 |
|---------|------|-----------|
| notebook | use_notebook, list_notebooks, read_notebook, restart_notebook, unuse_notebook | 노트북 관리 |
| cell | insert_cell, read_cell, delete_cell, overwrite_cell_source, execute_cell, insert_execute_code_cell | 셀 작업 |
| execution | execute_code | 코드 실행 |
| server | list_files, list_kernels | 서버 관리 |

#### antv-chart-mcp 도구 분류:
| 카테고리 | 도구 | 필요한 시각화 |
|---------|------|-------------|
| basic | generate_line_chart, generate_bar_chart, generate_column_chart, generate_pie_chart | 기본 차트 |
| statistical | generate_scatter_chart, generate_histogram_chart, generate_boxplot_chart, generate_violin_chart | 통계 차트 |
| advanced | generate_radar_chart, generate_funnel_chart, generate_sankey_chart, generate_treemap_chart | 고급 차트 |
| diagram | generate_mind_map, generate_flow_diagram, generate_fishbone_diagram, generate_organization_chart, generate_network_graph | 다이어그램 |
| map | generate_district_map, generate_pin_map, generate_path_map | 지도 |
| other | generate_area_chart, generate_dual_axes_chart, generate_liquid_chart, generate_venn_chart, generate_waterfall_chart, generate_word_cloud_chart | 기타 |

**출력:**
```markdown
## Step 3: 개별 도구 매핑 완료

### 필요한 도구 (X개):
#### serena-mcp (memory)
- ✅ mcp__plugin_development_serena-mcp__write_memory
- ✅ mcp__plugin_development_serena-mcp__read_memory
...

#### context7-mcp
- ✅ mcp__plugin_development_context7-mcp__resolve-library-id
...

### 불필요한 도구 (Y개):
#### playwright-mcp (전체)
- ❌ mcp__plugin_development_playwright-mcp__browser_click
...

#### serena-mcp (lsp) - 이 프로젝트에서 불필요
- ❌ mcp__plugin_development_serena-mcp__find_symbol
...
```

---

### Step 4: 토큰 절약량 계산

**필수 작업:**
1. 캐시에서 각 도구의 토큰 수 조회
2. deny 목록에 있는 도구들의 토큰 합계 계산
3. 절약률 계산

**출력:**
```markdown
## Step 4: 토큰 절약량 계산

### 비활성화되는 도구:
| MCP 서버 | 도구 수 | 토큰 |
|----------|--------|------|
| playwright-mcp | 24개 | 16,000 |
| serena-mcp (lsp) | 7개 | 8,500 |
| antv-chart-mcp | 27개 | 33,000 |
...

### 총 예상 절약: ~Xk tokens
### 예상 최종 MCP 토큰: ~Yk tokens
### 절약률: Z%
```

---

### Step 5: settings.json 생성

**필수 작업:**
1. 기존 `.claude/settings.json` 확인
2. 있으면 기존 설정과 병합
3. 없으면 새로 생성
4. `AskUserQuestion`으로 사용자 확인 요청

**settings.json 형식:**
```json
{
  "permissions": {
    "deny": [
      "mcp__plugin_development_playwright-mcp__browser_click",
      "mcp__plugin_development_playwright-mcp__browser_navigate",
      "mcp__plugin_development_serena-mcp__find_symbol",
      "mcp__plugin_data-science_jupyter-mcp-server__execute_cell"
    ]
  }
}
```

**중요:** 각 도구를 개별적으로 나열합니다. 와일드카드 패턴(`*`)은 사용하지 않습니다.

**출력:**
```markdown
## Step 5: settings.json 미리보기

```json
{
  "permissions": {
    "deny": [
      "mcp__plugin_development_playwright-mcp__browser_click",
      ...
    ]
  }
}
```

이 설정을 .claude/settings.json에 저장할까요?
```

---

### Step 6: 저장 및 안내

**필수 작업:**
1. 사용자 확인 후 `.claude/settings.json` 저장
2. 적용 방법 안내

**출력:**
```markdown
## Step 6: 완료

✅ .claude/settings.json 저장 완료

### 적용 방법:
1. Claude Code를 재시작하세요 (Cmd+Shift+P → "Reload Window")
2. `/context` 명령어로 토큰 절약 확인

### 롤백 방법:
- `.claude/settings.json` 파일을 삭제하면 원래대로 돌아갑니다

### 캐시 관리:
- MCP 도구 목록 업데이트: "MCP 도구 목록 업데이트해줘"
- 캐시 삭제: `delete_memory`로 `mcp-tools-cache` 삭제
```

---

## 캐시 업데이트 트리거

다음 상황에서 캐시 업데이트를 권장:
1. 새로운 MCP 서버 추가 시
2. 플러그인 업데이트 후
3. 캐시 생성 후 30일 이상 경과
4. 사용자가 명시적으로 요청 시

**업데이트 명령:**
- "MCP 도구 목록 업데이트해줘"
- "MCP 캐시 갱신해줘"
