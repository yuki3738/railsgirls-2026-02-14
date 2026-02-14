# Claude Code 引き継ぎドキュメント: Rails Girls アプリケーション

## プロジェクト概要

Rails Girls JP ガイド（https://railsgirls.jp/）に基づく「Idea Board（アイデア掲示板）」アプリケーションを、モダンな技術スタックで新規構築する。ガイドの写経ではなく、最新技術でアレンジした実装を行う。

## 技術スタック

- **Ruby**: 4.0.1（rbenv でインストール中 ← 現在ここ）
- **Rails**: 8.1.1
- **DB**: SQLite（開発用のみ）
- **CSS**: Tailwind CSS（tailwindcss-rails gem）
- **画像**: Active Storage + image_processing gem（ガイドの CarrierWave から変更）
- **テスト**: RSpec（rspec-rails gem）
- **環境**: macOS、ローカル開発のみ（デプロイ設定不要）

## 作業ディレクトリ

- ユーザーのソースコード: `/Users/minamiyayuki/src` 配下に作成
- rbenv パス: `/Users/minamiyayuki/.anyenv/envs/rbenv`
- シェル: zsh（`source ~/.zshrc` 必要）

## 現在の状態

- `rbenv install 4.0.1` を実行中（ダウンロード・コンパイル途中）
- アプリケーション未作成

## データモデル設計

```
Idea
├── name: string (NOT NULL, presence validation)
├── description: text
└── has_one_attached :picture (Active Storage)

Comment
├── user_name: string (NOT NULL, presence validation)
├── body: text (NOT NULL, presence validation)
└── belongs_to :idea

リレーション:
- Idea has_many :comments, dependent: :destroy
- Comment belongs_to :idea
```

## ページ一覧

| パス | コントローラ#アクション | 役割 |
|---|---|---|
| `/` | pages#home | カスタムホームページ |
| `/ideas` | ideas#index | アイデア一覧（カード形式） |
| `/ideas/new` | ideas#new | アイデア新規作成フォーム |
| `/ideas/:id` | ideas#show | 詳細 + コメント一覧・投稿 |
| `/ideas/:id/edit` | ideas#edit | 編集フォーム |
| `/pages/about` | pages#about | About ページ |

## ルーティング構成

```ruby
root "pages#home"
resources :ideas do
  resources :comments, only: [:create, :destroy]
end
get "pages/about"
```

## 実装フェーズ（この順で進める）

### Phase 1: プロジェクト基盤

1. Ruby 4.0.1 インストール確認
2. `rails new railsgirls --css tailwind` でアプリ作成（SQLite デフォルト）
3. RSpec セットアップ（rspec-rails gem 追加、`rails generate rspec:install`、spec ディレクトリ内に test ディレクトリ不要）
4. 共通レイアウト（application.html.erb）にナビゲーションバー作成（Tailwind CSS）

### Phase 2: Idea CRUD

1. `rails generate scaffold Idea name:string description:text`（picture は Active Storage で後から追加）
2. バリデーション追加（name: presence）
3. scaffold で生成されたビューを Tailwind CSS でカード形式に再設計
4. RSpec モデルテスト（バリデーション）

### Phase 3: 画像アップロード

1. Active Storage セットアップ（`rails active_storage:install`）
2. image_processing gem 追加
3. Idea モデルに `has_one_attached :picture` 追加
4. サムネイル variant 設定（一覧用リサイズ）
5. フォームに file_field 追加、show/index ビューに画像表示

### Phase 4: コメント機能

1. `rails generate model Comment user_name:string body:text idea:references`
2. アソシエーション設定、バリデーション追加
3. ネストされたルーティング設定
4. CommentsController（create, destroy のみ）
5. ideas/show にコメント一覧パーシャルとフォームパーシャル追加
6. RSpec モデルテスト

### Phase 5: 静的ページ・仕上げ

1. PagesController 作成（home, about アクション）
2. root パスを pages#home に設定
3. ホームページデザイン（アプリ紹介 + Ideas への導線）
4. About ページ作成
5. レスポンシブデザイン調整
6. システムテスト追加（アイデア作成→コメント投稿の主要フロー）
7. README.md 作成（セットアップ手順）

## Ruby 4.0 / Rails 8.1 バグ対応方針

互換性問題やバグ発生時、**ダウングレード・ワークアラウンドは行わない**。代わりに以下を整理して報告：

1. エラーメッセージ全文
2. 再現手順
3. 原因推定（gem / Ruby / Rails）
4. 関連 Issue / Changelog リンク
5. 報告先 GitHub Issues URL

## ガイドからの主な変更点まとめ

- Bootstrap → **Tailwind CSS**
- CarrierWave → **Active Storage**（Rails 標準、Ruby 4 互換性リスク回避）
- MiniMagick サムネイル → **Active Storage variant**（image_processing gem）
- 古い Rails 記法 → **Rails 8.1.1 標準**（Propshaft / Importmap）
