# langchain-learn · LangChain 练习仓

> 状态：**暂停**（2026-12-16 起）｜恢复点：**L01**（尚未开始）｜恢复条件：后端学到 D42 后（X0 v3.22：D43 起恢复，每周日推进，D106 完成 L10），或你明确说恢复。
> 暂停期间：不装包、不建 L01—L10、不改代码；`.venv` 与 `requirements.txt` 原样保留。

对应《X0 总计划学习》的 L01—L10，每周日 60 分钟：把手搓过的 RAG 知识点用框架重写一遍。
两版对照：手搓版在 `gov-rag-service`，框架版在这里。这里只做**对照练习**，不是 agent 应用本体；
应用本体（LangGraph、工具、记忆、接口）在 `gov-rag-service` 的 R26—R33。

## 目录

```text
langchain-learn/
├── L01/ … L10/          # 恢复后按节点建：当天的链、对照笔记、note.md
│                        # L10 是“工具注册与最小 Agent”，只做框架对照
├── docs/
│   ├── notes.md         # 四栏笔记：对象 / 错因 / 正确做法 / 复测日期
│   └── ledger/          # 周账 weekNN.md（每周日一行）
├── test_ollama.py       # 环境探针：Ollama 能出回答即通过；L01 开工时并进去
├── scripts/             # check_env.sh、push-all.sh
├── requirements.txt
├── VERSIONS.md
├── bug_note.md
└── README.md
```

## 恢复后第一件事

```bash
cd /Users/mac/Py_Projects_3.11/langchain-learn
source .venv/bin/activate
bash scripts/check_env.sh
python test_ollama.py
```

三条都过，再按计划 6.7 做 L01：`ChatPromptTemplate | ChatOllama | StrOutputParser` 跑通一条最小链。
L01—L09 没跑完不跳 L10；L10 只验证“模型能选对工具”，真正的 agent 应用回 `gov-rag-service`。

## 规则

- 一个节点一个文件夹（`L01/` … `L10/`），一天只推进一个节点。
- 本仓只放 LangChain 框架对照；后端接口、数据清洗、RAG 手搓版都不写到这里。
- 代码不 import `gov-rag-service`；对照用手抄或复制，不跨仓引用。
- 同一份输入，框架版与手搓版的结果要能对得上；对不上先查参数，不急着换模型。
- 记录只写本仓 `docs/`；RAG 的按 R 编号写 `gov-rag-service/docs/RAG_notes.md`。
- 依赖一改，同步 `requirements.txt` 与 `VERSIONS.md`。

## 环境

- Python 3.11.9，虚拟环境 `.venv`
- 依赖见 `requirements.txt`
- 本地模型：qwen3.5:4b（本机原生 Ollama，11434）
