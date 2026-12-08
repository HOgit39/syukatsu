# 就活サポートシステム(模擬新人研修・チーム開発MVP)

専門学校生の日々の就職活動と、担任教員の進捗管理を支えるWebアプリ。

## 構成

TypeScript + React + Express の `frontend/syukatsu-teacher/` が本物のアプリです。

- バックエンド: `frontend/syukatsu-teacher/backend` (Express + TypeScript、ポート:3001)
- フロントエンド: `frontend/syukatsu-teacher` (React + TypeScript + Vite、ポート:5173)
- データベース: リポジトリ直下の `app.db` (SQLite、バックとフロントで共有)

起動方法やAPIの一覧は `frontend/syukatsu-teacher/README.md` を見てください。

デモの手順は `docs/demo-script.md` を参照。

## 機能

- REQ-01志望企業登録・状況更新
- REQ-02選考メモ・振り返り記録
- REQ-03進捗ダッシュボード・企業別・CSV出力
- REQ-04学生詳細・指導記録

## 任意機能

- 要フォロー学生アラート: 2週間以上活動がない学生をダッシュボードに表示
- クラス就活統計グラフ: 内定率・選考ステータス別・志望職種別のグラフ表示
