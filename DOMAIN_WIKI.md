# Domain Wiki Workflow

このテンプレートは、特定ドメインの知識を `~/Projects/{domain}-wiki` のような個別リポジトリ / Obsidian vault として育てるためのもの。

例:

- `~/Projects/subsidy-wiki` — 補助金・助成金の知識
- `~/Projects/ai-agent-wiki` — AI agent 関連知識
- `~/Projects/legal-risk-wiki` — 法務・規制調査

## 推奨構成

ドメインごとに 1 vault / 1 Git repository を作る。

```text
~/Projects/
├── llm-wiki-template/     # 汎用テンプレート
├── subsidy-wiki/          # 補助金 wiki
├── legal-risk-wiki/       # 法務 wiki
└── ai-agent-wiki/         # AI agent wiki
```

各 wiki の中身:

```text
.
├── raw/
│   ├── articles/          # Web Clipper の保存先
│   └── assets/            # 画像・添付
├── wiki/
│   ├── entities/          # 組織・制度・人物・プロダクト
│   ├── concepts/          # 概念・制度・判断基準
│   ├── sources/           # raw の要約
│   └── synthesis/         # 横断分析・比較・調査結果
├── CLAUDE.md              # agent の運用ルール
├── index.md               # wiki カタログ
└── log.md                 # 操作ログ
```

## 新しいドメイン wiki を作る

テンプレートから作る:

```bash
cd ~/Projects/llm-wiki-template
bash scripts/create-domain-wiki.sh subsidy-wiki
```

作成後:

```bash
cd ~/Projects/subsidy-wiki
git init
git add .
git commit -m "Initial domain wiki template"
```

Obsidian では `Open folder as vault` で `~/Projects/subsidy-wiki` を開く。

## Web Clipper の保存先

Web Clipper には、Obsidian に登録された vault 名を指定する。物理パスが `~/Projects` か `~/Vaults` かは関係ない。

推奨:

- Vault: `subsidy-wiki`
- Folder: `raw/articles`
- Note name: `{{date|date:"YYYY-MM-DD"}}-{{title|slug}}`

詳細は `WEB_CLIPPER.md` を参照。

## 運用

1. Web Clipper で記事や資料を `raw/articles/` に保存する。
2. Claude Code / Codex をその wiki のルートで起動する。
3. `raw/articles/ に新しい資料を追加したので ingest して` と依頼する。
4. agent が `wiki/`、`index.md`、`log.md` を更新する。
5. まとまったら git commit する。

## ドメインを切り替える

補助金の作業をするときは `~/Projects/subsidy-wiki` を Obsidian と agent で開く。法務の作業をするときは `~/Projects/legal-risk-wiki` を開く。

ドメインを 1 つの vault に混ぜない方がよい。理由:

- `raw/` と `wiki/` の責務がドメインごとに明確になる。
- Web Clipper の保存先を間違えにくい。
- Git history がドメイン単位で追える。
- agent の `CLAUDE.md` をドメインごとに最適化できる。

