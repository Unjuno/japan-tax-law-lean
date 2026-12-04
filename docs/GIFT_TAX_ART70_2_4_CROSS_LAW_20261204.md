# Gift-tax cross-law check — art. 70の2の4 deduction

Status: `MODEL_DEFECT` candidate for the former ineligible branch, corrected in
this patch for the module's post-2015 scope. This is a model/source finding, not
a conclusion that the law itself is defective. Independent human legal review
remains pending.

## Pinned source coordinates

- 相続税法 `325AC0000000073`, revision
  `325AC0000000073_20260401_506AC0000000008`, SHA-256
  `C01BB9BE910CE849C82E26F1DD5D262DDF5BB55A1BF042512451460F275043A7`:
  art. 21の5(1) says to deduct ¥600,000; art. 21の7(1) supplies the general
  rate table after deductions under the preceding two articles.
- 租税特別措置法 `332AC0000000026`, revision
  `332AC0000000026_20261101_507AC0000000013`, SHA-256
  `E6E6013BBC0608C6B48DEA01D50AC847C3E5D094F0420223171FFE1B5CF8D5EE`:
  art. 70の2の4(1) says that for gifts acquired on or after 2001-01-01 the
  ¥1,100,000 deduction applies notwithstanding Inheritance Tax Act art. 21の5.
  Its para. (2) treats that amount as deducted under art. 21の5 for other
  inheritance/gift-tax provisions.
- The same Special Measures Law art. 70の2の5(1) says special-rate-eligible
  gifts use the rate table after the preceding article's deduction. Its general
  rate path still uses the art. 21の7 table after the art. 70の2の4 deduction.

The module's modeled gifts are in the post-2015 period of art. 70の2の5, so
art. 70の2の4's 2001 temporal condition is satisfied. This code does not add a
date input and does not model historical gifts before that cutoff.

## H / T / D / C / U

- **H** — Before this change, `specialGiftTax` fell back to `giftTax` when the
  lineal-ascendant or age gate was false. That path applied the standalone
  ¥600,000 art. 21の5 base instead of the applicable ¥1,100,000 art. 70の2の4
  amount. The witness `x = ¥1,000,000` produced ¥40,000 in that fallback but
  ¥0 after the art. 70の2の4 deduction and the general rate table.
- **T** — Source text was re-extracted from the pinned raw e-Gov snapshots at
  art. 21の5(1), 21の7(1), and 70の2の4(1)-(2). Kernel-decided boundary examples
  in `SpecialGiftRateTests.lean` cover ¥1,000,000, ¥1,100,000, ¥1,100,010 and
  ¥1,600,000. `SpecialGiftRateSpec.lean` uses the independent direct formula
  in `GiftTaxSpec.lean` for the general rate table.
- **D** — Source condition and amount agree with the corrected scoped model.
  The output is a statutory arithmetic slice only.
- **C** — `giftTax` remains a standalone model of art. 21の5 plus art. 21の7 and
  therefore still uses ¥600,000. It is not the composed post-2001 gift-tax
  calculation by itself. A non-eligible special-rate fact group still uses the
  general table; only its deduction is supplied by art. 70の2の4.
- **U** — The model treats the module's post-2015 year context as caller-fixed.
  It does not model the 2001 cutover, mixed special/general property allocation
  under art. 70の2の5(3), art. 21の6, or separate application facts. No
  universal or full-year tax computation is claimed.
