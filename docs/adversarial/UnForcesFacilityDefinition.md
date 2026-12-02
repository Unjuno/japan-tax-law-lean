### UnForcesFacilityDefinition.lean — 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律 第二条第一項第六号（CONDITION）

独立レビュー（独立再抽出／一次資料）。impl ヘッダは信頼せず、raw JSON・INVENTORY・生成補助・Lean 源から独立に再導出した。**H/T/D/C/U**。人間の法的判断を代行しない（LEGAL_REVIEW_PENDING）。

#### CHECK 1 — raw SHA／法身份
- **H（** raw バイトから独立再計算し INVENTORY と照合。
- **T（** sha `0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361` / rev `329AC0000000188_20260401_508AC0000000002` / status `CurrentEnforced` / source `data/raw/329AC0000000188_20260401_508AC0000000002.law.json`。
- **D（** **PASS**。byte 数・SHA・施行版・施行状態が一次資料と一致。判定。
- **C（** 一次資料 `data/raw/329AC0000000188_20260401_508AC0000000002.law.json`。
- **U（** 2026-11-15 固定スナップショットのみ。

#### CHECK 2 — 逐語 needle／出所
- **H（** needle を独立構成し JSON を再帰 walk して全局一致を数える。
- **T（** needle whole law=1、scoped 内に存在、srcpath `LawBody[1]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#6/ItemSentence/Column#2/Sentence#1`。
- **D（** **PASS**。全局 1、第二条 scoped 内、MAIN provision、not 附則。照合。
- **C（** 同文は他条・附則に重複しない。
- **U（** なし。

#### CHECK 3 — 禁止トークン／独立 spec／境界
- **H（** 実行コードに禁止トークンが無いか、spec* defs が impl 定義を再利用していないか、有限検査を普遍証明と混同していないか。
- **T（** forbidden []、`simp` 0、`omega` 0、`Classical.choice` 0、独立 spec、no statutory numeral、needle anchor、16-combination grid + universal `cases<;>rfl`、examples≥5、boundary≥3。
- **D（** **PASS**。禁止トークン 0。独立 spec は `&&` 連鎖を nested `if` で独立に転記、impl 名非参照。普遍 `agree_unForcesFacility` は `cases<;>rfl` のみ。判定。
- **C（** 構造的証明を選択。`LEGAL_REVIEW_PENDING`。
- **U（** 法的意味は人間レビュー事項。

#### CHECK 4 — 真の欠陥探索
- **H（** 合取の向き・不足条件の欠落・過剰包含を誤っていないか。
- **T（** 16-combination exhaustive grid + `agree_unForcesFacility`；true は全4条件が true のときのみ。
- **D（** **PASS（転記・符号化にブロッキング欠陥なし）**。off-by-one なし。スコープ留保。
- **C（** 数値は使わない。条件は discrete Bool。人間の法的レビューは別軸。
- **U（** F-1（非ブロッキング）: 各フラグの法的成立・下流効果・cross-law は別ユニット。

### Verdict
**ブロッキング欠陥なし。** raw SHA、needle 一意性、法身份、禁止トークン 0、独立 spec、needle anchor、boundary、axiom-free universal theorem すべて PASS。**法的正確性を主張しない。人間の法的レビューは未完了（LEGAL_REVIEW_PENDING）。**
