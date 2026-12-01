# Independent adversarial review — Reiwa5ElectionCondition

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### Reiwa5ElectionCondition.lean — 能登半島地震臨時特例法 第三条第二項（令和五年分・選択記載要件）

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 前項の適用は令和五年分の申告等で選択記載がある場合に限られる。これが誤りなら、needle の位置・年・法令のいずれかが一致しない。
- **T（再現検査）**: 生データ `506AC0000000001_20240221_000000000000000.law.json` の SHA-256 を再計算し `ca026cd7…be18` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回（Article:3 Paragraph#2）。`spec_literals = {5}` を確認し、原文の漢数字（五）で検証された。
- **D（合否）**: PASS。年 4 / 5 / 6 と選択記載の有無の組をカーネル決定で確認。`boundary_evidence_categories` は 5 種（zero, small_input, threshold_below, threshold_at, threshold_above, saturation）を検出。
- **C（対立解釈）**: 年 4・6 や選択記載のない申告を通す読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は後継者シフトによる別定式を用い、普遍定理を定義的に等しいとしてカーネル検証した（`#print axioms` は公理非依存を表示）。
- **U（不確かさ）**: 原文転写の忠実性のみ。前項の実質的内容、三種類の申告書の別、他の項は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 9 件、禁止トークン（sorry / admit / axiom / Classical.choice）0 件。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
