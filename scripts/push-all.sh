#!/usr/bin/env bash
# 推送到 Gitee（必须成功）+ GitHub（可选：连不上就跳过，下次网络恢复再跑一次自动补推）
set -u
cd "$(dirname "$0")/.." || exit 1
echo "仓库：$(basename "$PWD")"

# 明文密钥检查：命中即中止，不推任何远端
hits=$(grep -rn -iE "password|passwd|secret|api_key|access_key" . \
  --include="*.py" --include="*.yml" --include="*.yaml" --include="*.toml" --include="*.ini" \
  --exclude-dir=.venv --exclude-dir=.git --exclude-dir=__pycache__ \
  --exclude-dir=data --exclude-dir=out --exclude-dir=weeks \
  2>/dev/null | grep -vE '\$\{|\$\{\{|getenv|os\.environ|changeme|your_|placeholder|\*\*\*')
if [ -n "$hits" ]; then
  echo "疑似明文，先改再提交："
  echo "$hits"
  echo "✗ 已中止推送"
  exit 1
fi
echo "密钥检查：通过"

echo "→ 推 Gitee ..."
if ! git push origin HEAD; then
  echo "✗ Gitee 推送失败：先查网络或 Gitee 权限"
  exit 1
fi
echo "✓ Gitee 已同步"

# GitHub：5 秒内探不通就直接跳过，不影响 Gitee 已完成的推送
if ssh -o ConnectTimeout=5 -o BatchMode=yes -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
  echo "→ 推 GitHub ..."
  if git push gh HEAD; then
    echo "✓ GitHub 已同步"
  else
    echo "! GitHub 能连但推送被拒（权限或分支保护），提交仍在 Gitee"
  fi
else
  br=$(git rev-parse --abbrev-ref HEAD)
  if git rev-parse --verify -q "refs/remotes/gh/$br" >/dev/null; then
    pending=$(git rev-list --count "gh/$br..HEAD")
  else
    pending=$(git rev-list --count HEAD)
  fi
  echo "– GitHub 当前不可达，已跳过；待补推 ${pending} 个提交"
  echo "  网络恢复后再跑一次本脚本，会把积压的提交一次推上去"
fi
exit 0
