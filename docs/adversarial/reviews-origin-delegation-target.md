# Independent adversarial review — OriginDelegationTarget

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### OriginDelegationTarget.lean — 炭素鋼製突合せ溶接式継手不当廉売関税政令 第一条第三項（原産地の委任先）

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 本規定の原産地の定義は昭和29年政令150号第四条の二第四項に委任される。これが誤りなら、needle の位置・委任先番号のいずれかが一致しない。
- **T（再現検査）**: 生データ `429CO0000000324_20180331_430CO0000000121.law.json` の SHA-256 を再計算し `6c7bc7c3…3cd3db` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回（Article:1 Paragraph#3）。`spec_literals = {2,4,29,150}` を確認し、原文の漢数字（二・四・二十九・百五十）で検証された。
- **D（合否）**: PASS。正確な五つ組 (29,150,4,2,4) と各座標の近傍 ((29,150,4,2,3), (29,150,4,1,4), (29,150,3,2,4), (29,151,4,2,4), (30,150,4,2,4)) をカーネル決定で確認。
- **C（対立解釈）**: 年・号・条・条の枝番号・項のいずれかが異なる委任先を許容する読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は全constantを後継者シフトした別定式を用い、普遍定理を定義的に等しいとしてカーネル検証した（`#print axioms` は公理非依存を表示）。
- **U（不確かさ）**: 原文転写の忠実性のみ。委任先政令の実質的規則は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 12 件、禁止トークン（sorry / admit / axiom / Classical.choice）0 件。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
