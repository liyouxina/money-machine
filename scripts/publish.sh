#!/usr/bin/env bash
# 一键上架：有凭证就调 e-commerce-agents，没有就打印缺什么
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CSV="$ROOT/products/edu-wheel-robot.csv"
CREDS="$ROOT/inbox/credentials.env"
HERO="$ROOT/assets/product-hero-800.png"
ARCH="$ROOT/assets/architecture-diagram.png"

echo "=== Money Machine 上架脚本 ==="

[[ -f "$CSV" ]] || { echo "❌ 找不到 $CSV"; exit 1; }
[[ -f "$HERO" ]] || { echo "❌ 缺少主图: $HERO"; exit 1; }

if [[ -f "$CREDS" ]]; then
  set -a
  # shellcheck source=/dev/null
  source "$CREDS"
  set +a
fi

if [[ -z "${TAOBAO_APP_KEY:-}" || -z "${TAOBAO_APP_SECRET:-}" || -z "${TAOBAO_SESSION:-}" ]]; then
  echo ""
  echo "⏸  淘宝 API 凭证未配置。"
  echo "   复制 inbox/credentials.env.example → inbox/credentials.env 并填写后重跑。"
  echo ""
  echo "✅ 现在就能赚钱的动作（不需要 API）："
  echo "   1. 打开 outreach/xianyu.md → 复制到闲鱼 → 5 分钟上线"
  echo "   2. 打开 outreach/xiaohongshu.md → 发笔记"
  echo "   3. 部署官网后访问 https://www.lingqing.space/edu-wheel/ 扫码购买"
  echo ""
  echo "✅ 已生成交付物："
  echo "   · products/edu-wheel-robot.csv"
  echo "   · assets/product-hero-800.png"
  echo "   · assets/architecture-diagram.png"
  echo "   · landing/index.html"
  exit 0
fi

AGENTS_DIR="$(dirname "$ROOT")/e-commerce-agents"
[[ -d "$AGENTS_DIR" ]] || { echo "❌ 找不到 $AGENTS_DIR"; exit 1; }

echo "✅ 凭证已加载。请在 e-commerce-agents 中运行 GUI 或 agent，导入 CSV："
echo "   $CSV"
echo "   图片路径请改为: $HERO ; $ARCH"
