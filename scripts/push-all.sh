#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.." || exit 1

# 1) Gitee：无条件必推，失败才中断
if ! git push origin main; then
  echo "✗ Gitee 推送失败：先查网络或 Gitee 权限"
  exit 1
fi
echo "✓ Gitee 已同步"

# 2) GitHub：6 秒内探不通就跳过，不阻塞
if ssh -o ConnectTimeout=6 -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
  if git push gh main; then
    echo "✓ GitHub 已同步"
  else
    echo "! GitHub 能连但推送被拒（权限或分支保护），提交仍在 Gitee"
  fi
else
  pending=$(git rev-list --count gh/main..main 2>/dev/null || echo "未知")
  echo "– GitHub 当前不可达，已跳过；本地待补推 ${pending} 个提交"
  echo "  哪天网络能连上，再跑本脚本一次就会把积压全部推上去"
fi
exit 0
