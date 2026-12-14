---
name: ymm4-video-production
description: >-
  Use this skill when creating, editing, or reviewing YMM4 (YukkuriMovieMaker4)
  commentary or gameplay videos featuring Zundamon and Shikoku Metan. Covers
  project templates, asset paths, layer layout coordinates, opening greetings,
  cut/speed rules, subtitle formatting, PSD facial expressions, VOICEVOX speed
  and user dictionary registration, and timeline/preview validation.
---

# YMM4 解説・実況動画制作スキル

`ymm4` MCP と VOICEVOX を連携し、`1920×1080` / `60fps` のずんだもん・四国めたん解説・実況動画をテンポよく作成するための標準ワークフローと設計基準です。

---

## 1. 基本設定・テンプレート・使用素材

- **プロジェクト解像度 / FPS**: `1920×1080` / `60fps`
- **テンプレート・参考プロジェクト**:
  - 解説動画テンプレート: `%USERPROFILE%\Videos\ymm4\解説動画テンプレート.ymmp`
  - 実況・まとめ参考プロジェクト: `%USERPROFILE%\Videos\ymm4\FEエンゲージ_1章2章まとめ.ymmp`
- **素材フォルダ（`%USERPROFILE%\Videos\ymm4\素材` 配下を必ず使用する）**:
  - ずんだもん立ち絵: `%USERPROFILE%\Videos\ymm4\素材\立ち絵\ずんだもん\ずんだもん立ち絵素材2.3.psd`
  - 四国めたん立ち絵: `%USERPROFILE%\Videos\ymm4\素材\立ち絵\四国めたん\四国めたん立ち絵素材2.1.psd`
  - 字幕・パネル背景: `%USERPROFILE%\Videos\ymm4\素材\字幕背景.png`（1920×200）
- **VOICEVOX 起動前提**:
  - 再生・書き出しのみなら起動不要な場合があるが、**セリフの編集・追加・再合成を行う際は事前に VOICEVOX を起動しておく**（API: `http://127.0.0.1:50021`）。

---

## 2. 画面レイアウト・立ち絵座標基準（1920×1080）

| レイヤー | 役割 | 設定値・配置ルール |
| --- | --- | --- |
| `Layer 0` | 映像・資料動画 | `Zoom=81.48%`, `X=0`, `Y=-100`（上端 `-540` 〜 `+340` の 880px に収め、字幕帯と重ねない） |
| `Layer 1` | 下部字幕帯（通し） | `素材\字幕背景.png`（`Y=440`、動画全体と同尺）。ボイス追加時の重複背景は削除する |
| `Layer 2` | ずんだもん立ち絵 | 左側（1人時も左）：`X=-820`, `Y=540`, `Zoom=40%`, `IsInverted=true`（右向き・中央向き） |
| `Layer 3` | 四国めたん立ち絵 | 右側：`X=820`, `Y=520`, `Zoom=33%`, `IsInverted=false`（左向き・中央向き） |
| `Layer 5` | 説明用透過暗幕 | 説明テキスト表示区間のみ：`字幕背景.png`, `Opacity=80%`, `Zoom=380%`, `Y=-100` |
| `Layer 6 / 8` | （自動背景の隔離先） | ボイス追加時に自動生成される `字幕背景.png` は統合時に削除する |
| `Layer 7` | ずんだもんボイス・字幕 | `Y=445`, `BasePoint=CenterCenter`, `FontSize=45` |
| `Layer 9` | 四国めたんボイス・字幕 | `Y=445`, `BasePoint=CenterCenter`, `FontSize=45` |
| `Layer 10` | 見出し用ダーク帯 | 説明テキスト表示区間のみ：`字幕背景.png`, `Opacity=92%`, `Zoom=70%`, `Y=-370` |
| `Layer 11` | 説明本文テキスト | 白 `#FFFFFFFF`, `FontSize=38`, `Bold=true`, `Style="Border"`, `LineHeight2=125`, `Y=-75` |
| `Layer 12` | 説明見出しテキスト | ゴールド `#FFFFD84D`, `FontSize=52`, `Bold=true`, `Style="Border"`, `StyleColor="#FF101828"`, `Y=-370` |

> **立ち絵配置の原則**: 胸から下を画面下端外へ落として「上半身のみ」を下部帯の左右に収め、上部映像を極力隠さない。

---

## 3. 構成・カット編集と倍速ルール

1. **冒頭構成**
   - 冒頭は必ず以下の定型挨拶フローから始める：
     1. ずんだもん「こんにちは、ずんだもんなのだ！」
     2. 四国めたん「四国めたんです。」
     3. ずんだもん「今日は〇〇をやっていくのだ！／紹介していくのだ！」
   - ゲーム起動時の設定変更画面など本編外パートは除外する。
   - タイトルロゴ等の映像を短く（例：`0〜600f`）見せて導入挨拶を行い、ロゴが引いた後（例：`600f〜`）から必要に応じて説明テキスト（透過黒背景＋見出し/本文分離）を表示する。
2. **本編のカット・倍速（`PlaybackRate`）**
   - ムービーや長い移動は `ContentOffset` を指定した複数クリップに分割してカットする。
   - 移動・雑魚戦・冗長な戦闘は `PlaybackRate=120`〜`200`（例：移動・雑魚戦 `150〜200`、重要な攻防 `120〜150`、決着・クリアシーン `100` 等倍）で緩急をつけ、テンポよくまとめる。
   - 章の切り替えでは無理に章タイトルまで読み上げず、簡潔に次章へ繋ぐ。
3. **エンディング**
   - 動画の最後でその回の区切り（どこまで進んだか）を伝えたうえで、以下の締めの挨拶を入れる：
     - **「それでは、ご視聴ありがとうございました。」** をずんだもん（`Layer 7`）と四国めたん（`Layer 9`）の開始フレームを揃えて **2人の声を重ねて** 配置する。
     - **次の動画がある場合**は、**「また次の動画でお会いしましょう」** を入れる。

---

## 4. 字幕・音声・表情の品質基準

### 字幕（`VoiceItem.Serif`）
- 1行に詰め込まず、左右にはみ出さないよう **1行 20〜28文字前後**で `\n` 改行して **2行以内** に収める。
- 読み上げ用（`Hatsuon`）と表示用（`Serif`）は独立しているため、VOICEVOX 合成後に `Serif` のみ改行整形できる。

### VOICEVOX 読み上げ速度・辞書
- `Characters` および各 `VoiceItem` の `VoiceParameter.Speed` は **`110`（110%）** を基本とする。
- `Hatsuon` を確認し、誤読される固有名詞がある場合は VOICEVOX ユーザー辞書 API（`http://127.0.0.1:50021/user_dict_word`）に登録したうえで該当 `VoiceItem` を再合成する。
  - 例：`神竜` → `シンリュウ`、`神竜王` → `シンリュウオウ`、`守り人` → `モリビト`

### PSD立ち絵の表情（`TachieFaceParameter`）
- 全 `VoiceItem` で `TachieFaceParameter.IsEnabled = true` とし、`EyeAnimation: "Default"`, `MouthAnimation: "Default"` で目パチ・口パクを連動させる。
- `EnableLayerPaths` に PSD 内の正確な排他レイヤーパスを指定して、感情に合わせた表情（眉・目・口）を設定する：
  - **ずんだもん**（`ずんだもん立ち絵素材2.3.psd`）
    - 笑顔・元気: `!眉/*上がり眉`, `!目/*にっこり`（または `!目/*><`）, `!口/*ほあー`
    - 解説・通常: `!眉/*普通眉`, `!目/*目セット/!黒目/*カメラ目線`, `!口/*むふ`
    - 真剣・注意: `!眉/*怒り眉`, `!目/*目セット/!黒目/*カメラ目線2`（または `*見開き白目`）, `!口/*お`
  - **四国めたん**（`四国めたん立ち絵素材2.1.psd`）
    - 笑顔・喜び: `!眉/*ごきげん`, `!目/*目セット/!黒目/*カメラ目線`（または `!目/*><`, `!目/*目閉じ`）, `!口/*ほほえみ`（または `!口/*わあー`）
    - 気合・注意: `!眉/*ややおこ`（または `!眉/*おこ`）, `!目/*目セット/!黒目/*カメラ目線`（または `*見開き白目`）, `!口/*む`（または `!口/*お`）
    - 疑問・慎重: `!眉/*こまり`, `!目/*目セット/!黒目/*目そらし`（または `*普通目2`）, `!口/*△`（または `!口/*む`）

---

## 5. 制作・検証チェックリスト

1. **キャラ設定パス確認**: `.ymmp` 内の立ち絵パスが `%USERPROFILE%\Videos\ymm4\素材\立ち絵\...` を指していること。
2. **ボイス追加と重複整理**: `add_item(sub_action="voice")` で実音声長を取得し、重複する自動 `字幕背景.png`（Layer 6 / 8）を削除すること。
3. **タイムライン検証**: `ymm4_interact(action="validate", include_gaps=false)` で `errors: 0`, `warnings: 0`, `score: 100` を確認すること。
4. **プレビュー確認**: `ymm4_preview(action="seek_capture")` でタイトル・説明画面・本編画面の重なりや文字切れがないか目視確認すること（`.ymmp` 読み込み時に確認ダイアログが出た場合は `cua-driver` でバックグラウンド処理する）。
