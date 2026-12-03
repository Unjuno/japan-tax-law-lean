# Independent adversarial review — SelfExerciseNotPrevented

### SelfExerciseNotPrevented.lean — 不当廉売関税政令 第八条ただし書

独立再抽出（JSON walk + SHA-256 再計算）で原文・施行版を照合。
- **H（反証可能仮説）**: 当該ただし書は国税通則法第43条第1項ただし書の税関長権限について税関長自ら行うことを妨げない。
- **T（再現検査）**: needle verbatim-unique; SHA-256 一致; spec は実装名非参照。
- **D（判定）**: PASS。`preventsSelfExercise` 恒偽; カーネル決定。
- **C（対立解釈）**: 妨げるとする読みは原文と不整合。`#print axioms` 公理非依存。
- **U（不確かさ）**: 実質的権限は未モデル化。人間の法的レビュー保留。
禁止トークン 0 件。
