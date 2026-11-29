# MCP / コネクタ / プラグイン一覧

何を使っていたか忘れないためのメモ。秘密情報（トークンなど）はここに書かない。
今の状態は `claude mcp list` で確認できる。

## claude.ai のコネクタ

claude.ai の Settings > Connectors で接続する。アカウントに紐づくので、Claude アプリでも Claude Code（ログイン済み）でもそのまま使える。

| コネクタ | URL | 用途 |
| --- | --- | --- |
| Claude Docs | https://api.anthropic.com/v1/pages/mcp | Claude のドキュメント |
| GitHub | - | リポジトリ、PR、issue |
| Gmail（2アカウント） | https://gmailmcp.googleapis.com/mcp/v1 | メールの検索・下書き |
| Google Calendar（2アカウント） | https://calendarmcp.googleapis.com/mcp/v1 | 予定の確認・作成 |
| Google Drive（2アカウント） | https://drivemcp.googleapis.com/mcp/v1 | ファイル |
| Google Docs | https://docsmcp.googleapis.com/mcp/v1 | ドキュメント |
| Google Sheets | https://sheetsmcp.googleapis.com/mcp/v1 | スプレッドシート |
| Google Slides | https://slidesmcp.googleapis.com/mcp/v1 | スライド |
| Notion | https://mcp.notion.com/mcp | ドキュメント、メモ |
| Slack（2ワークスペース） | https://mcp.slack.com/mcp | メッセージの検索・送信 |
| Box | https://mcp.box.com | ファイル |
| Spotify | https://mcp-gateway-external-pilot.spotify.net/mcp | 音楽 |
| Context7 | https://mcp.context7.com/mcp | ライブラリの最新ドキュメント |
| Claude in Chrome | - | ブラウザ操作（Chrome 拡張） |

※ Slack の2つ目（`Slack 60f532cd`）は 2026-11-29 時点で「Needs authentication」。

## Claude Code のプラグイン

`claude/settings.json` の `enabledPlugins` で管理している。

- `context7@claude-plugins-official`（MCP 付き。claude.ai の Context7 コネクタと重複していて、こちらは未認証）
- `Notion@claude-plugins-official`
- `frontend-design@claude-plugins-official`
- `claude-md-management@claude-plugins-official`
- `agent-browser@agent-browser`（marketplace: `vercel-labs/agent-browser`）
- `slack-by-salesforce`（Slack MCP 付き。settings.json の外で入れたもの。未認証）

## ローカルの MCP サーバー

`~/.claude.json` に保存される。このファイルは状態も含むので symlink では管理しない。
新しく追加したら、ここにコマンドを書いておく。

### premiere-pro

Adobe Premiere Pro を操作する MCP。mise の node（22）にグローバルで入れた `premiere-pro-mcp` コマンドを使う。

```sh
# インストール（npm パッケージ名は要確認）
mise exec node@22 -- npm install -g premiere-pro-mcp

# Claude Code に登録（PATH に頼らずフルパスで登録する）
claude mcp add --scope user premiere-pro -- "$(mise where node@22)/bin/premiere-pro-mcp"
```

元の登録先: `$HOME/.local/share/mise/installs/node/22/bin/premiere-pro-mcp`。
node のバージョンを上げると入れ直しが必要。

### ableton-live（別PCで使用・詳細未確認）

別PCで Ableton Live 用の MCP を使っている。パッケージ名と登録コマンドはまだ確認していない。
その PC で `claude mcp list` と `claude mcp get <name>` を実行して、ここに追記する。
