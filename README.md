# langchain-learn · LangChain 练习仓库

> 当前版本：v1（2026-12-12 初版），环境基线见 `VERSIONS.md`。

对应《X0 总计划学习》的 L01—L10，每周日 60 分钟：把手搓过的 RAG 知识点用框架重写一遍。
两版代码放一起对照：手搓版在 gov-rag-service，框架版在这里。

## 环境

- Python 3.11.9，虚拟环境 `.venv`
- 依赖见 requirements.txt
- 本地模型：qwen3.5:4b（本机原生 Ollama，11434）

## 开工自检

`bash scripts/check_env.sh`：docker、端口、Ollama、venv 一次看完，四项都 OK 再开始。

## 目录

- `L01`—`L10` 每个节点一个文件夹，放当天的链、对照笔记、note.md

## 每天收尾

`bash scripts/push-all.sh`：Gitee 必推，GitHub 能连才推。
