# Independent adversarial review — TariffRateReadingScope

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### TariffRateReadingScope.lean — 関税定率法等改正法施行令 第十四条第三項（読替え参照範囲）

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 本規定の読替えは関税定率法の (15,2), (16,2), (17,4) を対象とする。これが誤りなら、needle の位置・条項番号・法令番号のいずれかが一致しない。
- **T（再現検査）**: 生データ `420CO0000000164_20090401_421CO0000000107.law.json` の SHA-256 を再計算し `f151fa28…8baba` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回（Article:14 Paragraph#3 TableColumn）。`spec_literals = {2,4,5,13,15,16,17,43,54}` を確認し、いずれも原文の漢数字で検証された。
- **D（合否）**: PASS。対象 3 組と近傍 ((15,3), (16,1), (17,2), (18,4)) をカーネル決定で確認。`boundary_evidence_categories` は 4 種を検出。
- **C（対立解釈）**: 15/16/17 条の他の項や 18 条を対象に含む読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は全constantを後継者シフトした別定式を用い、普遍定理を定義的に等しいとしてカーネル検証した（`#print axioms` は公理非依存を表示）。
- **U（不確かさ）**: 原文転写の忠実性のみ。被引用規定の実質的効果と周辺の表は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 12 件、禁止トークン（sorry / admit / axiom / Classical.choice）0 件。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
