#!/usr/bin/env bash
# grokapr install script
# Usage: bash install.sh
#
# インストール手順:
# 1. npm install で依存関係をインストール
# 2. Playwright のブラウザをインストール（chromium）
# 3. ~/.local/bin/grokapr にラッパースクリプトを配置

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="${HOME}/.local/bin"

echo "🔧 grokapr インストール開始..."
echo "   リポジトリ: ${SCRIPT_DIR}"

# Step 1: npm install
echo ""
echo "📦 npm install..."
cd "$SCRIPT_DIR"
npm install

# Step 2: Playwright chromium
echo ""
echo "🌐 Playwright chromium インストール..."
npx playwright install chromium

# Step 3: Wrapper script
echo ""
echo "📝 ラッパースクリプト配置..."
mkdir -p "$INSTALL_DIR"

WRAPPER_SRC="${SCRIPT_DIR}/grokapr-browser-wrapper"
WRAPPER_DST="${INSTALL_DIR}/grokapr"

if [[ -f "$WRAPPER_DST" ]]; then
  echo "   既存の ${WRAPPER_DST} をバックアップ → ${WRAPPER_DST}.bak"
  mv "$WRAPPER_DST" "${WRAPPER_DST}.bak"
fi

cp "$WRAPPER_SRC" "$WRAPPER_DST"
chmod +x "$WRAPPER_DST"

echo ""
echo "✅ インストール完了!"
echo ""
echo "━━ 次のステップ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  # PATH に ~/.local/bin が含まれているか確認"
echo '  echo $PATH | tr ":" "\n" | grep local'
echo ""
echo "  # 含まれていなければ .zshrc に追加"
echo '  echo '\''export PATH="$HOME/.local/bin:$PATH"'\'' >> ~/.zshrc'
echo "  source ~/.zshrc"
echo ""
echo "  # 初回起動"
echo "  grokapr daemon        # Chrome 起動"
echo "  # ブラウザで grok.com を開き X/Twitter でログイン"
echo "  grokapr setup         # ワークフロー設定"
echo "  grokapr run --new     # レビュー開始"
echo ""
