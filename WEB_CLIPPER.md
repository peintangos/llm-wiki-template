# Obsidian Web Clipper Setup

このテンプレートを ZIP ダウンロードして新しい wiki を作るときの Web Clipper 設定手順。

## Vault の場所

Obsidian vault は任意のフォルダに置ける。`/Users/matsuojumpei/Vaults` は Obsidian で vault 作成時に選ばれていた保存先であり、Web Clipper の制約ではない。

Web Clipper が見るのは主に vault 名。パスではなく、Obsidian に登録されている vault 名を指定する。

## 新しい wiki を作る

1. このリポジトリの ZIP をダウンロードする。
2. ZIP を展開し、フォルダ名を新しい vault 名に変更する。例: `my-llm-wiki`
3. Obsidian で `Open folder as vault` を選び、そのフォルダを開く。
4. Web Clipper の設定に新しい vault 名を追加する。
5. Web Clipper の保存先 folder を `raw/articles` にする。

## Web Clipper の設定

1. ブラウザの Obsidian Web Clipper 拡張を開く。
2. 歯車アイコンから settings を開く。
3. Vault 一覧に新しい vault 名を追加する。
4. Template を作成または複製する。
5. Template の Vault に新しい vault 名を指定する。
6. Folder に `raw/articles` を指定する。
7. Note name は `{{title}}` または `{{date|date:"YYYY-MM-DD"}}-{{title|slug}}` にする。

複数 wiki を使う場合は、vault ごとに Web Clipper template を複製して Vault だけ差し替えるのが安全。

## 推奨テンプレート本文

```markdown
---
source_url: {{url}}
author: {{author}}
published: {{published}}
captured_at: {{date}}
tags:
  - clippings
---

# {{title}}

{{content}}
```

## うまく保存されない場合

- Web Clipper に入力した vault 名が Obsidian の vault 名と完全一致しているか確認する。
- vault パスではなく vault 名を指定する。
- Folder は `/raw/articles` ではなく `raw/articles` と書く。
- Obsidian で対象 vault を一度開いてから再実行する。
