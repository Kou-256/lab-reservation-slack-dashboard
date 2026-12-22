# セットアップと運用

[← READMEに戻る](../README.md)

## 開発

Node.js 22以上を使用します。

```sh
npm ci
npm test
npm run typecheck
npm run dashboard:build
```

Cloudflareアカウントに自分のD1を作り、wrangler.tomlのdatabase_idとSlackの各IDを設定してください。本番設定・秘密鍵・既存データは含まれません。

```sh
npx wrangler login
npm run db:local
npm run db:remote
npx wrangler secret put SLACK_BOT_TOKEN
npx wrangler secret put SLACK_SIGNING_SECRET
npx wrangler secret put ADMIN_TOKEN
npx wrangler secret put DASHBOARD_SECRET
npm run deploy
```

Slack Appはslack-http-manifest.yamlを参考に作成し、URLを自分のWorkerの/slack/eventsへ変更します。Signing Secretによる署名検証が必要です。DBのresourcesに自分の設備設定を登録し、member_namesに利用者を登録します。config内はテスト用の架空フィクスチャで、本番に投入しないでください。予約初期データの投入は自動化していません。

タブレット画面は/dashboard/です。共通URLの発行はscripts/dashboard-shared-url.mjs、利用者の有効・無効はscripts/dashboard-member.mjsを使用します。.env.exampleの値は自分の環境で設定します。個人PINは廃止し、登録済みの氏名を選択して操作します。他人の名前でも操作できるため、研究室内でURLを共有する運用です。秘密URL・QRはアクセス権限そのものなので公開しないでください。

## 公開範囲

旧Python版、運用記録、実データSQL、画像、バックアップ、端末キー、PIN一覧は含めていません。固有名詞とIDは架空値に置換しています。実際の履歴取り込みに依存したテスト1件は除外しています。

## 全員が使う共通URL

スマートフォン・タブレット・PCで同じ秘密URLを使用できます。端末別の配布や利用台数の登録は不要です。`node --env-file=.env scripts/dashboard-shared-url.mjs`で共通URLを1つ発行し、`backups/dashboard-shared-link/研究室共通URL.html`から配布してください。再実行しても同じURLを使います。`--rotate`を付けると共通URLを再発行し、旧URLとその接続を無効化します。秘密を含む生成物はGit対象外です。同じ研究室内ネットワークから多数の端末が開いても、正常な接続を失敗回数として数えません。
