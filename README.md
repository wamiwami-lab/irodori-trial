# IrodoriTrial

Irodori TTS v5（端末内日本語音声合成）で、ジャービス声の参照音声クローンを
iPhone実機で試すための試作アプリ。

- 土台: Corvelis/irodori-tts-coreml v0.3.1 のサンプル `IrodoriV5Trial`
  （Apache-2.0。LICENSE / NOTICE / LICENSES を保持）
- 試作改変: 合成文例と話し方指定の初期値、参照音声
  `jarvis-reference.wav`（自前の合成音声、現行tts-effect生成）の同梱と
  初回起動時の自動登録
- モデルは同梱しない。アプリのモデルタブでINT8（約1.46GiB）を
  Hugging Faceからダウンロードする（iOS 18以降、Wi-Fi推奨）
- ビルド: GitHub Actions（macos-15、XcodeGen、未署名IPA）→ SideStore導入

## 試聴手順

1. SideStoreでIPAをインストールして起動（参照音声は自動登録される）
2. モデルタブでINT8をダウンロード（約1.46GiB、空き容量確認）
3. 合成タブで事前ロード→合成。初期文例と話し方指定が入っている
4. 文例を変えて、声質・運び・読み・速度（RTF表示）を確認
