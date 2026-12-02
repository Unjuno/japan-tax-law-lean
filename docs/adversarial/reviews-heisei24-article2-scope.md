# Independent adversarial review — Heisei24Article2ParagraphScope

### Heisei24Article2ParagraphScope.lean — 国税質問検査章規則 附則第一条ただし書

独立再抽出（JSON walk + SHA-256 再計算）で原文・施行版を照合した。

- **H（反証可能仮説）**: 早期施行は (24,1,1) かつ本則 2(2)/2(3) に限られる。
- **T（再現検査）**: 生データの SHA-256 を再計算しヘッダーと一致。needle は substring 1 回・exact leaf 1 回。漢数字（二十四・二・三）で spec literal を検証。
- **D（合否・判定）**: PASS。日付・条項の境界をカーネル決定で確認。
- **C（対立解釈）**: 他の項・第三条・他日付は closed examples で棄却。`independent_spec_ok=True`、循環なし。`#print axioms` は公理非依存。
- **U（不確かさ）**: 一般施行規則は未モデル化（`LEGAL_REVIEW_PENDING`）。

禁止トークン 0 件。法的正确性の主張ではない。人間の法的レビューは保留。
