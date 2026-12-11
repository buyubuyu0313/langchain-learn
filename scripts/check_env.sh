#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.." || exit 1
echo "== langchain-learn 自检 =="
ollama list 2>/dev/null | grep -q "qwen3.5" && echo "ollama qwen3.5: OK" || echo "ollama qwen3.5: 缺失"
[ -x .venv/bin/python ] && echo "python: $(.venv/bin/python -V 2>&1)" || echo "python: .venv 缺失"
