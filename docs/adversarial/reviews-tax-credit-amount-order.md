# Independent adversarial review — TaxCreditAmount1ExceedsAmount2

### TaxCreditAmount1ExceedsAmount2.lean — 租税特別措置透明化法施行令 第二条

独立再抽出（JSON walk + SHA-256 再計算）で原文・施行版を照合。

- **H（反証可能仮説）**: 措置法第五十九条の二第一項は第一号金額が第二号金額を超える場合に限り適用。
- **T（再現検査）**: needle verbatim-unique; SHA-256 一致; 独立 spec は実装名非参照。
- **D（判定）**: PASS。0/0,1/0,0/1,等値,小,大 をカーネル決定。
- **C（対立解釈）**: 等値を含む読みは棄却。`#print axioms` 公理非依存。
- **U（不確かさ）**: 実質的税額控除規則は未モデル化（LEGAL_REVIEW_PENDING）。

禁止トークン 0 件。人間の法的レビュー保留。
