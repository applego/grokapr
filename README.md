# grokapr — Grok Automated Plan Reviser

Grok (grok.com) を Playwright + CDP で自動操作し、AI 駆動開発の計画レビューを行うツール。

API key 不要。X/Twitter ログインのみで動作。

[gapr](https://github.com/applego/gapr) のフォークで、バックエンドを Google AI Studio (Gemini) から Grok に変更。

## クイックスタート

```bash
# インストール
bash install.sh

# 初回起動
grokapr daemon        # Chrome 起動
# ブラウザで grok.com → X/Twitter ログイン

# ワークフロー設定
grokapr setup

# レビュー実行
grokapr run --new
```

## アーキテクチャ

gapr と同じ Daemon + CDP アーキテクチャ:

1. **Daemon**: Chrome を1プロセスとして起動し、CDP ポート (9323) で待機
2. **Client**: `grokapr run` が CDP 経由で daemon に接続し、タブを操作
3. **Tab isolation**: 各ワークフローが独立したタブで動作、混線なし

## 詳細

`SKILL.md` を参照。
