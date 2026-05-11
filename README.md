# Markdown → EPUB 変換ワークフロー

Kindle出版を目的とした、MarkdownファイルおよびJPEG/PNG画像を自動でEPUBに変換するワークフローです。  
原稿を `drafts/` に置いてスクリプトを実行するだけで、`output/` にEPUBが生成されます。

---

## セットアップ

### 1. Calibre Portableのインストール

1. [Calibre公式サイト](https://calibre-ebook.com/download_portable) からCalibre Portableをダウンロードします。
2. ダウンロードしたフォルダをそのまま `F:\issue\Calibre Portable\` に配置します。

配置後のパスが以下のようになっていることを確認してください。

```
F:\issue\Calibre Portable\Calibre\ebook-convert.exe
```

---

## ディレクトリ構成

```
F:\issue\
├── drafts\                # 原稿置き場
│   ├── *.md               # Markdown原稿（build.bat の対象）
│   ├── images\            # カバー画像（cover.jpg または cover.png）
│   ├── photos\            # 写真集用画像（build_photo.bat の対象）
│   └── manga\             # マンガ用画像（build_manga.bat の対象）
├── output\                # 変換後のEPUBファイルの出力先
├── scripts\
│   ├── build.bat          # Markdown → EPUB 変換スクリプト
│   ├── build_photo.bat    # 写真集 → EPUB 変換スクリプト
│   └── build_manga.bat    # マンガ → EPUB 変換スクリプト
├── Calibre Portable\      # Calibre本体（Gitには含めない）
│   └── Calibre\
│       └── ebook-convert.exe
└── README.md
```

---

## スクリプト一覧

### build.bat — Markdown → EPUB

`drafts\` 直下の `.md` ファイルを1ファイルずつEPUBに変換します。

**使い方**

1. 原稿のMarkdownファイル（`.md`）を `F:\issue\drafts\` に置きます。
2. スクリプトを実行します。

```bat
F:\issue\scripts\build.bat
```

3. `F:\issue\output\` に同名の `.epub` ファイルが生成されます。

```
Converting: sample.md
OK: sample.epub
Done.
```

`drafts\images\cover.jpg`（または `cover.png`）が存在する場合は自動的にカバーとして使用されます。

---

### build_photo.bat — 写真集 → EPUB

`drafts\photos\` 内のJPEG/PNG画像をすべてまとめて **1つの `photobook.epub`** に変換します。

**使い方**

1. 写真画像（`.jpg` / `.jpeg` / `.png`）を `F:\issue\drafts\photos\` に置きます。
2. スクリプトを実行します。

```bat
F:\issue\scripts\build_photo.bat
```

3. `F:\issue\output\photobook.epub` が生成されます。

```
Found 42 image(s). Building photobook.epub...
OK: photobook.epub
Done.
```

**主な変換オプション**

| オプション | 値 | 内容 |
|---|---|---|
| `--jpeg-compression-level` | `85` | JPEG圧縮品質 |
| `--reduce-image-to` | `1600 1600` | 最大解像度を1600×1600に制限 |

---

### build_manga.bat — マンガ → EPUB

`drafts\manga\` 内の画像を**ファイル名順**にソートしてまとめ、**1つの `manga.epub`** に変換します。右綴じ・マンガ向けの設定が適用されます。

**使い方**

1. マンガの画像（`.jpg` / `.jpeg` / `.png`）をページ順のファイル名で `F:\issue\drafts\manga\` に置きます。
2. スクリプトを実行します。

```bat
F:\issue\scripts\build_manga.bat
```

3. `F:\issue\output\manga.epub` が生成されます。

```
Found 120 image(s). Building manga.epub...
OK: manga.epub
Done.
```

**主な変換オプション**

| オプション | 内容 |
|---|---|
| `--manga-input` | マンガ用入力プロファイルを使用 |
| `--right-to-left` | 右綴じ（右→左）の読み順を指定 |
| `--no-process-images` | 画像の自動加工を無効化 |

---

## 共通事項

- いずれのスクリプトも `drafts\images\cover.jpg`（または `cover.png`）が存在する場合、カバー画像として自動設定されます。
- 対象画像が1枚も見つからない場合はエラーメッセージを表示して終了します。
- エラーが発生した場合は `FAILED:` と表示されます。

---

## GitHubへのアップロードに関する注意

`Calibre Portable\` フォルダはサイズが大きいため、Gitリポジトリには含めないでください。  
`.gitignore` に以下を追加することを推奨します。

```
Calibre Portable/
output/
```

`output/` の生成物も基本的にはコミット不要です。  
原稿（`drafts/`）とスクリプト（`scripts/`）のみをGitで管理してください。
