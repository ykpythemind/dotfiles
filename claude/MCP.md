# MCP / コネクタ / プラグイン一覧

何を使っていたか忘れないためのメモ。秘密情報（トークンなど）はここに書かない。

## claude.ai のコネクタ

claude.ai の Settings > Connectors で接続する。アカウントに紐づくので、Claude アプリでも Claude Code（ログイン済み）でもそのまま使える。

| コネクタ | 用途 |
| --- | --- |
| GitHub | リポジトリ、PR、issue |
| Gmail | メールの検索・下書き |
| Google Calendar | 予定の確認・作成 |
| Google Drive / Docs / Sheets / Slides | ファイルの読み書き |
| Notion | ドキュメント、メモ |
| Slack | メッセージの検索・送信 |
| Box | ファイル |
| Spotify | 音楽 |
| Context7 | ライブラリの最新ドキュメント |
| Claude in Chrome | ブラウザ操作（拡張機能） |

※ Gmail / Google Calendar / Google Drive は2つずつ接続されている（複数アカウント）。

## Claude Code のプラグイン

`claude/settings.json` の `enabledPlugins` で管理している。

- `context7@claude-plugins-official`
- `Notion@claude-plugins-official`
- `frontend-design@claude-plugins-official`
- `claude-md-management@claude-plugins-official`
- `agent-browser@agent-browser`（marketplace: `vercel-labs/agent-browser`）

## ローカルの MCP サーバー（claude mcp add で入れたもの）

`~/.claude.json` に保存される。このファイルは状態も含むので symlink では管理しない。
追加したら、ここにコマンドを書いておく。

```sh
# 例:
# claude mcp add --scope user <name> -- <command> <args...>
```

今入っているものは `claude mcp list` で確認できる。
