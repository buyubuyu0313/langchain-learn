# VERSIONS · v1

基线日期 2026-12-12 ｜ 生效区间 2026-12-12 — 2027-04-07

规则：一行一改，升级另起一行，不覆盖旧行。改这里的同时必须改 requirements.txt。

## 本机环境

- macOS 27.2.1 / arm64
- Python 3.11.9（.venv）
- pip 26.3
- 虚拟环境共 208 个包（含传递依赖），完整清单见 requirements.txt

## 关键依赖

| 依赖 | 版本 | 用途 |
|---|---|---|
| langchain | 1.2.12 | 主包，只留接口 |
| langchain-core | 1.2.18 | 提示、模型、解析器等核心抽象 |
| langchain-community | 0.4.1 | 第三方集成 |
| langchain-ollama | 1.0.1 | 连接本地 Ollama |
| langgraph | 1.1.2 | 状态图与 Agent |
| ollama | 0.6.2 | 调用本机模型 |

## 模型

- 本地大模型：qwen3.5:4b（本机原生 Ollama，11434）

## 变更记录

| 日期 | 版本 | 变更 |
|---|---|---|
| 2026-12-12 | v1 | 初版：LangChain 1.2 系列 + langgraph 1.1，独立 .venv |
