# git-cleanup

gitの履歴を整理するユーティリティ。

- コミット時刻がコミット順（トポロジカル順）と一致しない場合、前のコミット+1秒に自動修正する
- jujutsu (jj) が残す `refs/jj/keep/` 参照を一括削除する

## インストール

```bash
curl -fsSL https://raw.githubusercontent.com/WangeSpyAI/git-cleanup/main/install.sh | bash
```

`git-*` という名前の実行ファイルはgitのサブコマンドとして認識されるため、`git cleanup` で呼び出せる。

## 使い方

```bash
# 現在のブランチに対して実行
git cleanup

# ブランチを指定して実行
git cleanup feature/my-branch
```

## 動作

1. `refs/jj/keep/` 以下の参照をすべて削除
2. 指定ブランチのコミットをトポロジカル順に走査
3. 前のコミットより古い（または同じ）タイムスタンプを持つコミットを検出
4. `git filter-branch` で該当コミットのauthor date / committer dateを修正（前のコミット+1秒）
5. 修正後の履歴を表示

## 注意

- `filter-branch` は履歴を書き換えるため、push済みのコミットに対しては force push が必要になる
- 実行前にブランチの状態を確認すること
