---
name: grokapr
description: Grok Automated Plan Reviser — browser-use でログイン済み Chrome 経由で Grok にプロンプト送信。API key 不要、X/Twitter ログインのみ。
user-invocable: true
metadata:
  skillport:
    category: workflow
    tags: [grok, plan-review, browser-use, xai]
---

# grokapr — Grok Automated Plan Reviser (browser-use edition)

> browser-use CLI で Grok を自動操作。API key 不要。X/Twitter ログインのみ。

## gapr との違い

| | gapr | grokapr |
|---|---|---|
| ターゲット | Google AI Studio | grok.com |
| ログイン | Google | X/Twitter |
| ブラウザ制御 | Playwright 直操作 (CDP) | **browser-use CLI** (bot検知回避) |
| ban リスク | 低い | **低い** (ヒューマンライク操作) |

## セットアップ

```bash
# 1. 初回ログイン
grokapr login

# 2. ワークフロー作成
grokapr setup
```

## 使い方

```bash
grokapr run --new              # 新規チャットでレビュー
grokapr run                    # 既存チャット継続
grokapr run -w arch-consult    # ワークフロー指定
grokapr run --dry-run          # プロンプト確認のみ
grokapr ask "質問"              # 単発質問
```

## コマンド一覧

| コマンド | 説明 |
|---------|------|
| `grokapr login` | ブラウザで X ログイン |
| `grokapr run [options]` | レビュー実行 |
| `grokapr ask "質問"` | 単発質問 |
| `grokapr setup` | ワークフロー作成 |
| `grokapr list` | ワークフロー一覧 |
| `grokapr history` | ラウンド履歴 |
