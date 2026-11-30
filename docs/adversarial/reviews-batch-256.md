# Adversarial review — batch 256

Mechanical (not human) re-extraction and cross-check of
ForeignResidentBondCreditTenPercent against the pinned source. Reproducible
from committed bytes; NOT a human legal review. No approval field recorded;
legal review stays LEGAL_REVIEW_PENDING.

### ForeignResidentBondCreditTenPercent.lean — law 337CO0000000227 第十七条(1)

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 337CO0000000227, revision 337CO0000000227_20260401_508CO0000000083,
  Article 17, Paragraph 1, Item 1, Column 2, Sentence 1.
- 独立再抽出: law in INVENTORY, absent from VE/pins/audit before this unit;
  deps empty, coverage COMPUTABLE_SLICE_ONLY. Needle occurs exactly once in the
  scoped 2229-char Article 17.
- 数値: 「百分の十」 = 10/100 = 1/10 (`matched_spellings({10,100}, needle)` =
  `{'10':['十'],'100':['百']}`); `clause_correspondence({10,100}, …)` True via
  exact rate-ratio parse. `NORM|2da7e4fb…` is the full queue id; an initially
  hand-truncated id in the header was replaced with the full queue value.
- 計算: `ratioApplied` floors `amount*num/den` (den=0 isolated as 0);
  `periodTax` floors `prorated gain * 10 / 100`; `credit` saturates at 0.
  Kernel-decided: 45 (1/2), 90 (2/2), 0 (den=0 / withheld=0), 9% floor case.
- 独立仕様: specProrate/specRate/specCredit use match-based restatement and
  different variable structure; `agreeProrate` (by_cases/simp), `agreeRate`
  (simp), `agreeCredit` (rfl after rewrite) proved in the kernel. A first
  attempt used `/--!` (doc comment, illegal before `namespace`) and an
  unsatisfiable example `specCredit 100 100 4 2 = 0`; both corrected after
  Lean rejected them. Recorded rather than hidden.
- 判定 (H/T/D/C/U): H（源泉徴収所得税に所有期間割合を乗じた額から期間対応差益
  に百分の十を乗じた額を控除）, T（10/100 pinned, kanji 「十」「百」）, D（kernel
  decide + rfl）, C（cell-unique needle、rate-ratio verification、独立仕様、
  境界・分母0）, U（割合の算出、償還差益の導出、他号・他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
