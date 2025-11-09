---
marp: true
title: 中間発表
size: 16:9
theme: custom
footer: "yyyy/mm/dd"
paginate: true
---

<!-- _class: top -->
# スライドタイトル
## サブタイトル or English Title

<div class="detail">
<ul>
    <li>その他書きたいこと</li>
    <li>発表者：未来太郎 etc...</li>
</ul>
</div>

---
<!-- class: normal -->
## Marpとは？

**Marp**（Markdown Presentation Ecosystem）は、Markdownでスライドを作成できるツールです。

### 主な特徴

- 📝 **シンプル**: Markdownで記述可能
- 🎨 **カスタマイズ**: CSSでテーマを自由に設定
- 🚀 **高速**: 軽量で素早くビルド
- 📦 **複数形式対応**: HTML、PDF、PPTXに出力可能

---

## 環境構築

### 必要なもの

1. Ubuntu 22.04 LTS
2. Docker
3. make

---

### セットアップ手順

```bash
# Dockerイメージをビルド
make build-image

# プレビューを起動
make serve
```

---

## コマンド一覧

| コマンド | 説明 |
|---------|------|
| `make build-image` | Dockerイメージをビルド |
| `make html` | HTMLファイルを生成 |
| `make pdf` | PDFファイルを生成 |
| `make serve` | リアルタイムプレビュー |
| `make stop` | プレビュー停止|
| `make clean` | 生成ファイルを削除 |

---

## カスタムテーマ

`custom.css`でテーマをカスタマイズできます。

### カスタマイズ例

- **カラースキーム**: CSS変数で一括変更
- **フォント**: 好みのフォントを指定
- **レイアウト**: セクションクラスで柔軟に調整

*このスライド自体がカスタムテーマの実例です！*

---

## コードの表示

Marpではコードブロックも綺麗に表示できます。

```python
def hello_marp():
    """Marpでスライド作成"""
    slides = ["シンプル", "美しい", "効率的"]
    for slide in slides:
        print(f"Marpは{slide}です！")

hello_marp()
```
