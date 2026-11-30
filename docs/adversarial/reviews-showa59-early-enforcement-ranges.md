# Independent adversarial review — Showa59EarlyEnforcementRanges

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### Showa59EarlyEnforcementRanges.lean — 国連軍地位協定所得税法等臨時特例法施行令 附則第一条ただし書

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 本ただし書は施行日を昭和59年9月1日とし、対象を本則 2・4〜13・20、附則 4〜9 と列挙する。これが誤りなら、needle の位置・条番号・日付のいずれかが一致しない。
- **T（再現検査）**: 生データ `329CO0000000128_20190107_430CO0000000161.law.json` の SHA-256 を再計算し `e2b739a8…f95d` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回（SupplProvision 内の Article:1 Sentence#2）。`spec_literals = {2,4,9,13,20,59}` を確認し、いずれも原文の漢数字（二・四・九・十三・二十・五十九）で検証された。
- **D（合否）**: PASS。境界は 2/3、4/13/14、20/21、附則 4/9/10、および指定日 (59,9,1) と異なる日をカーネル決定で確認。`boundary_evidence_categories` は 4 種を検出。
- **C（対立解釈）**: 3、14、21、附則 10 や誤った日付を例外に含む読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は後継者シフトによる別定式を用い、普遍定理を定義的に等しいとしてカーネル検証した（`#print axioms` は公理非依存を表示）。
- **U（不確かさ）**: 原文転写の忠実性のみ。西暦換算、他の附則条項、残余規定の一般施行規則は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 16 件、禁止トークン（sorry / admit / axiom / Classical.choice）0 件。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
