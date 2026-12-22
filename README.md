<h1 align="center"><img src="docs/images/hero.webp" alt="Lab Reservation — 研究室の装置を、Slackとタブレットで予約。" width="100%" /></h1>

<p align="center"><a href="docs/setup.md">セットアップ</a> ・ <a href="docs/tablet-ui.md">タブレット画面</a> ・ <a href="SECURITY.md">セキュリティ</a></p>

研究室の装置や共同設備を、Slackとタブレットのどちらからでも予約できるシステムです。Cloudflare Workersで動き、サーバーの管理は要りません。

<img src="docs/images/flow.webp" alt="Slackで予約すると、重なりを自動でチェックし、どの画面にも同じ状況が表示される" width="100%" />

## 画面

![設備ごとの予約が並ぶ1日のタイムライン](docs/images/timeline.webp)

| いま空いている設備がわかる | その場で予約できる |
| --- | --- |
| ![設備ごとの予約状況カード](docs/images/cards.webp) | ![日時と利用者を選ぶ予約画面](docs/images/booking.webp) |

<sub>画面の設備名・利用者名・予約は、すべて架空のデータです。</sub>

## できること

| | |
| --- | --- |
| **Slackで操作** | ボタンと入力画面で、予約・変更・キャンセル・早期終了・延長 |
| **タブレットで確認** | 設備一覧、日付別タイムライン、自動更新。スマートフォンやPCでも同じ画面 |
| **設備に合わせた予約** | 1台を占有する予約、台数を指定する予約、故障・点検の登録 |
| **カレンダー連携** | ICSの購読と、Googleカレンダー連携（任意） |
| **重複を防ぐ** | 予約の競合検知、再送時の二重保存防止、操作の記録 |

> [!IMPORTANT]
> 共用端末では、登録済みの氏名を選んで操作します。本人確認はしないため、研究室の中だけで秘密URLを共有する使い方を想定しています。秘密URLとQRコードは公開しないでください。

## 動かす

Node.js 22以上が必要です。

```sh
npm ci
npm test
npm run dashboard:build
```

Cloudflare D1とSlack Appの設定、デプロイ、共通URLの配り方は[セットアップと運用](docs/setup.md)にまとめています。

**使っている技術:** TypeScript / Cloudflare Workers / D1 / Slack API

## ライセンス

[MIT License](LICENSE)。同梱するNoto Sans JPフォントはSIL Open Font License 1.1です。依存パッケージについては[第三者ライセンス](THIRD_PARTY_NOTICES.md)をご覧ください。
