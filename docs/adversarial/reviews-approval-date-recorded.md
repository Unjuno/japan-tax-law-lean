# Independent adversarial review — ApprovalDateRecorded

### ApprovalDateRecorded.lean — 不当廉売関税政令 第六条表

独立再抽出（JSON walk + SHA-256 再計算）で原文・施行版を照合。
- **H（反証可能仮説）**: 当該納税地につき第十三条第一項ただし書の承認を受けた年月日が記録されているか。
- **T（再現検査）**: needle verbatim-unique; SHA-256 一致; spec 実装名非参照。
- **D（判定）**: PASS。some/none カーネル決定。`#print axioms` 公理非依存。
- **C（対立解釈）**: 記録の有無以外は未モデル化。
- **U（不確かさ）**: 実質的効果未モデル化。人間の法的レビュー保留。
禁止トークン 0 件。
