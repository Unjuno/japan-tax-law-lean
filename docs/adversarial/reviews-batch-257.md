# Adversarial review — batch 257

Mechanical (not human) re-extraction and cross-check of
UncollectedGasWeightTax against the pinned source. Reproducible from committed
bytes; NOT a human legal review. No approval field recorded; legal review stays
LEGAL_REVIEW_PENDING.

### UncollectedGasWeightTax.lean — law 341CO0000000005 第十二条(3)二

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 341CO0000000005, revision 341CO0000000005_20250401_507CO0000000006,
  Article 12, Paragraph 3, Item 2, Column 2, Sentence 1.
- Selection note: the Coordinator's first candidates for this law included the
  ArticleCaption 「（販売代金領収不能の場合の承認申請等）」; it was rejected as a
  non-substantive caption. The substantive item-2 computation was selected
  instead and its needle occurs exactly once in the scoped 821-char article.
- 独立再抽出: law in INVENTORY, absent from VE/pins/audit before this unit;
  deps empty, coverage COMPUTABLE_SLICE_ONLY. Numerals in the clause are
  structural 「二」; no rate literal is claimed. `clause_correspondence` passes
  via the pinned needle anchor without inventing unattested literals.
- 計算: `proratedWeight` floors `weight*num/den` (den=0 isolated as 0);
  `taxAmount` floors `proratedWeight*rateNum/rateDen` (rateDen=0 isolated as 0).
  Kernel-decided: 100@1/2→50, 101@1/2→50 (floor), 100@1/2×5/100→2,
  100@1/2×1/2→25, zero denominators→0.
- 独立仕様: specWeight/specTax use match-based restatement; `agreeWeight` and
  `agreeTax` proved with `by_cases`/`simp`/`rw`. Spec imports the impl only for
  the bridge, not for its definitions.
- 判定 (H/T/D/C/U): H（領収不能販売代金の割合を重量に乗じ、移出日の税率で
  計算した金額）, T（needle を cell 単位で pin、数値は入力として明示）, D（kernel
  decide + 再構成）, C（caption 候補の除外、cell-unique needle、二段階 floor、
  分母 0 の分離、独立仕様）, U（承認手続、第一号の全额不収、免除ガス、他条・
  法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
