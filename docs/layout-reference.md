# macOSでの配列と綴り

正本: [wkr-layout](https://github.com/yuhkis/wkr-layout)、固定commit `125019cc5e171d3137dce9e758bf5d5b36da0906`。

# わから配列 v2 配列表

配列版 **2.0.0-beta.6**。`data/layout-v2.json` から生成。

![わから配列 2.0.0-beta.6 のキー配置](https://raw.githubusercontent.com/yuhkis/wkr-layout/125019cc5e171d3137dce9e758bf5d5b36da0906/docs/images/keymap-v2.svg)

## ひと目で

左手の行キーで行（子音）を、右手の段キーで段（母音）を選びます。行キー単打はあ段で、`W E R` は「わから」、`E K` は「き」です。
各キーが単打で出すものを、JISキーボードの位置で示します。

| | 小指 | 薬指 | 中指 | 人差し指 | 人差し指 | 人差し指 | 人差し指 | 中指 | 薬指 | 小指 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 上段 | `Q` ぁ行 | `W` わ行 | `E` か行 | `R` ら行 | `T` ぱ行 | `Y` っ | `U` ゆ | `I` よ | `O` や | `P` ー |
| 中段 | `A` が行 | `S` さ行 | `D` た行 | `F` な行 | `G` は行 | `H` あ | `J` う | `K` い | `L` お | `;` え |
| 下段 | `Z` ざ行 | `X` ふぁ行 | `C` だ行 | `V` ま行 | `B` ば行 | `N` いぇ | `M` ん | `,` 、 | `.` 。 | `/` ？ |

- `M` は ん、`Y` は っ、`P` は ー、`/` は ？、Shift+`/` は ・ です。`,` `.` は入力方式の句読点設定のまま通します。
- `N` は単打で いぇ、行キーの後で ぇ の段です（`E N` きぇ、`S N` しぇ、`D N` ちぇ）。
- 行キーの後に段キー（`H` `K` `J` `;` `L` `O` `U` `I` `N`）以外を打つと、行のあ段を確定してからそのキーの文字になります（`E M` かん、`E Y` かっ、`E P` かー）。
  あ段のかなの直後に段キーのかなを続けるときは `H` を明示します（かい＝`E H K`、かや＝`E H O`）。
- 記号・矢印を出す規則はありません。IMEのかな漢字変換で入力します。

## 行と段の組み合わせ

行キー（`W J` は ゔ の行で、3打鍵目で段を選ぶ）の後に段キーを打ちます。表は五十音の順です。

| 行キー | 単打 | `H` あ段 | `K` い段 | `J` う段 | `;` え段 | `L` お段 | `O` ゃ | `U` ゅ | `I` ょ | `N` ぇ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `E` | か | か | き | く | け | こ | きゃ | きゅ | きょ | きぇ |
| `S` | さ | さ | し | す | せ | そ | しゃ | しゅ | しょ | しぇ |
| `D` | た | た | ち | つ | て | と | ちゃ | ちゅ | ちょ | ちぇ |
| `F` | な | な | に | ぬ | ね | の | にゃ | にゅ | にょ | にぇ |
| `G` | は | は | ひ | ふ | へ | ほ | ひゃ | ひゅ | ひょ | ひぇ |
| `V` | ま | ま | み | む | め | も | みゃ | みゅ | みょ | みぇ |
| `R` | ら | ら | り | る | れ | ろ | りゃ | りゅ | りょ | りぇ |
| `W` | わ | わ | うぃ | ゔ | うぇ | を | ゐ | ゑ | うぉ |  |
| `A` | が | が | ぎ | ぐ | げ | ご | ぎゃ | ぎゅ | ぎょ | ぎぇ |
| `Z` | ざ | ざ | じ | ず | ぜ | ぞ | じゃ | じゅ | じょ | じぇ |
| `C` | だ | だ | ぢ | づ | で | ど | でぃ | でゅ | どぅ | ぢぇ |
| `B` | ば | ば | び | ぶ | べ | ぼ | びゃ | びゅ | びょ | びぇ |
| `T` | ぱ | ぱ | ぴ | ぷ | ぺ | ぽ | ぴゃ | ぴゅ | ぴょ | ぴぇ |
| `X` | ふぁ | ふぁ | ふぃ | ふゅ | ふぇ | ふぉ | てぃ | てゅ | とぅ | ふぇ |
| `W J` | ゔ | ゔぁ | ゔぃ | ゔ | ゔぇ | ゔぉ | ゔゃ | ゔゅ | ゔょ |  |
| `Q` | ぁ | ぁ | ぃ | ぅ | ぇ | ぉ | ゃ | ゅ | ょ |  |

## 全規則

| キー | 出力 | 種別 | Apple日本語入力へ送る綴り |
| --- | --- | --- | --- |
| `E` | か | kana | ka |
| `E H` | か | kana | ka |
| `E K` | き | kana | ki |
| `E J` | く | kana | ku |
| `E ;` | け | kana | ke |
| `E L` | こ | kana | ko |
| `E O` | きゃ | kana | kya |
| `E U` | きゅ | kana | kyu |
| `E I` | きょ | kana | kyo |
| `E N` | きぇ | kana | kye |
| `S` | さ | kana | sa |
| `S H` | さ | kana | sa |
| `S K` | し | kana | shi |
| `S J` | す | kana | su |
| `S ;` | せ | kana | se |
| `S L` | そ | kana | so |
| `S O` | しゃ | kana | sha |
| `S U` | しゅ | kana | shu |
| `S I` | しょ | kana | sho |
| `S N` | しぇ | kana | sye |
| `F` | な | kana | na |
| `F H` | な | kana | na |
| `F K` | に | kana | ni |
| `F J` | ぬ | kana | nu |
| `F ;` | ね | kana | ne |
| `F L` | の | kana | no |
| `F O` | にゃ | kana | nya |
| `F U` | にゅ | kana | nyu |
| `F I` | にょ | kana | nyo |
| `F N` | にぇ | kana | nye |
| `D` | た | kana | ta |
| `D H` | た | kana | ta |
| `D K` | ち | kana | ti |
| `D J` | つ | kana | tu |
| `D ;` | て | kana | te |
| `D L` | と | kana | to |
| `D O` | ちゃ | kana | tya |
| `D U` | ちゅ | kana | tyu |
| `D I` | ちょ | kana | tyo |
| `D N` | ちぇ | kana | tye |
| `G` | は | kana | ha |
| `G H` | は | kana | ha |
| `G K` | ひ | kana | hi |
| `G J` | ふ | kana | hu |
| `G ;` | へ | kana | he |
| `G L` | ほ | kana | ho |
| `G O` | ひゃ | kana | hya |
| `G U` | ひゅ | kana | hyu |
| `G I` | ひょ | kana | hyo |
| `G N` | ひぇ | kana | hye |
| `V` | ま | kana | ma |
| `V H` | ま | kana | ma |
| `V K` | み | kana | mi |
| `V J` | む | kana | mu |
| `V ;` | め | kana | me |
| `V L` | も | kana | mo |
| `V O` | みゃ | kana | mya |
| `V U` | みゅ | kana | myu |
| `V I` | みょ | kana | myo |
| `V N` | みぇ | kana | mye |
| `R` | ら | kana | ra |
| `R H` | ら | kana | ra |
| `R K` | り | kana | ri |
| `R J` | る | kana | ru |
| `R ;` | れ | kana | re |
| `R L` | ろ | kana | ro |
| `R O` | りゃ | kana | rya |
| `R U` | りゅ | kana | ryu |
| `R I` | りょ | kana | ryo |
| `R N` | りぇ | kana | rye |
| `W` | わ | kana | wa |
| `W H` | わ | kana | wa |
| `W K` | うぃ | kana | wi |
| `W J` | ゔ | kana | vu |
| `W ;` | うぇ | kana | we |
| `W L` | を | kana | wo |
| `W O` | ゐ | kana | wyi |
| `W U` | ゑ | kana | wye |
| `W I` | うぉ | kana | who |
| `A` | が | kana | ga |
| `A H` | が | kana | ga |
| `A K` | ぎ | kana | gi |
| `A J` | ぐ | kana | gu |
| `A ;` | げ | kana | ge |
| `A L` | ご | kana | go |
| `A O` | ぎゃ | kana | gya |
| `A U` | ぎゅ | kana | gyu |
| `A I` | ぎょ | kana | gyo |
| `A N` | ぎぇ | kana | gye |
| `Z` | ざ | kana | za |
| `Z H` | ざ | kana | za |
| `Z K` | じ | kana | zi |
| `Z J` | ず | kana | zu |
| `Z ;` | ぜ | kana | ze |
| `Z L` | ぞ | kana | zo |
| `Z O` | じゃ | kana | zya |
| `Z U` | じゅ | kana | zyu |
| `Z I` | じょ | kana | zyo |
| `Z N` | じぇ | kana | zye |
| `C` | だ | kana | da |
| `C H` | だ | kana | da |
| `C K` | ぢ | kana | di |
| `C J` | づ | kana | du |
| `C ;` | で | kana | de |
| `C L` | ど | kana | do |
| `C O` | でぃ | kana | deli |
| `C U` | でゅ | kana | delyu |
| `C I` | どぅ | kana | dolu |
| `C N` | ぢぇ | kana | dye |
| `B` | ば | kana | ba |
| `B H` | ば | kana | ba |
| `B K` | び | kana | bi |
| `B J` | ぶ | kana | bu |
| `B ;` | べ | kana | be |
| `B L` | ぼ | kana | bo |
| `B O` | びゃ | kana | bya |
| `B U` | びゅ | kana | byu |
| `B I` | びょ | kana | byo |
| `B N` | びぇ | kana | bye |
| `T` | ぱ | kana | pa |
| `T H` | ぱ | kana | pa |
| `T K` | ぴ | kana | pi |
| `T J` | ぷ | kana | pu |
| `T ;` | ぺ | kana | pe |
| `T L` | ぽ | kana | po |
| `T O` | ぴゃ | kana | pya |
| `T U` | ぴゅ | kana | pyu |
| `T I` | ぴょ | kana | pyo |
| `T N` | ぴぇ | kana | pye |
| `X` | ふぁ | kana | fa |
| `X H` | ふぁ | kana | fa |
| `X K` | ふぃ | kana | fi |
| `X J` | ふゅ | kana | fyu |
| `X ;` | ふぇ | kana | fe |
| `X L` | ふぉ | kana | fo |
| `X O` | てぃ | kana | teli |
| `X U` | てゅ | kana | telyu |
| `X I` | とぅ | kana | tolu |
| `X N` | ふぇ | kana | fe |
| `H` | あ | kana | a |
| `K` | い | kana | i |
| `J` | う | kana | u |
| `;` | え | kana | e |
| `L` | お | kana | o |
| `O` | や | kana | ya |
| `U` | ゆ | kana | yu |
| `I` | よ | kana | yo |
| `N` | いぇ | kana | ye |
| `Y` | っ | kana | ltu |
| `M` | ん | kana | nn |
| `P` | ー | kana | - |
| `/` | ？ | kana | ? |
| `Shift+/` | ・ | kana | / |
| `Q H` | ぁ | kana | la |
| `Q K` | ぃ | kana | li |
| `Q J` | ぅ | kana | lu |
| `Q ;` | ぇ | kana | le |
| `Q L` | ぉ | kana | lo |
| `Q O` | ゃ | kana | lya |
| `Q U` | ゅ | kana | lyu |
| `Q I` | ょ | kana | lyo |
| `Q` | ぁ | kana | la |
| `Q W` | ゎ | kana | lwa |
| `W J H` | ゔぁ | kana | va |
| `W J K` | ゔぃ | kana | vi |
| `W J J` | ゔ | kana | vu |
| `W J ;` | ゔぇ | kana | ve |
| `W J L` | ゔぉ | kana | vo |
| `W J O` | ゔゃ | kana | vya |
| `W J U` | ゔゅ | kana | vyu |
| `W J I` | ゔょ | kana | vyo |

句読点 `,` `.` と単独の括弧は入力方式の設定に従います。
ヵ・ヶの直接規則はありません。「かげつ」「かしょ」などからかな漢字変換します。
Google / azooKey のv2テーブルは生成と構造を検査済みですが、各IMEでの実入力は未確認です。
