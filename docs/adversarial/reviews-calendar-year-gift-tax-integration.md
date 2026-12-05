# Calendar-year gift-tax composition regression

**Regression ID:** `calendar-year-gift-tax-2026-01`
**Classification:** `MODEL_DEFECT` (combined model branch; no defect asserted in the statutes)
**Review status:** self-audit only; independent challenge and human legal review remain pending.

## H — Falsifiable claim

For a single gift with ¥1,000,000 already determined as its taxable value, no
other gifts in that calendar year, and no other deductions or special facts,
the tax is ¥0 under the current ¥1,100,000 deduction in 租税特別措置法 art.
70の2の4(1), regardless of whether the donor/recipient facts qualify for the
special rate table. The rate table matters only after the deduction leaves a
positive taxable amount.

## T — Reproduction and source basis

Pinned e-Gov source snapshots and `data/INVENTORY.json` identify these
CurrentEnforced revisions:

* 相続税法: `325AC0000000073_20260401_506AC0000000008`,
  SHA-256 `C01BB9BE910CE849C82E26F1DD5D262DDF5BB55A1BF042512451460F275043A7`.
  Art. 21の5 states a ¥600,000 basic deduction; art. 21の7 defines the general
  progressive table.
* 租税特別措置法: `332AC0000000026_20261101_507AC0000000013`,
  SHA-256 `E6E6013BBC0608C6B48DEA01D50AC847C3E5D094F0420223171FFE1B5CF8D5EE`.
  Art. 70の2の4(1) says to deduct ¥1,100,000 notwithstanding art. 21の5;
  paragraph 2 deems that amount deducted under art. 21の5 for other tax-law
  provisions. Art. 70の2の5(1) selects its special table after the preceding
  article's deduction.

On base `af5149b32f6a9cc667d0c6d4ebecb7eec8965406`, evaluation in the isolated
worktree produced:

```text
giftTax 1_000_000                         = 40000
specialGiftTax ⟨false, true⟩ 1_000_000   = 40000
```

The combined function therefore fell back to the lower-level art. 21の5
¥600,000-only slice for an ineligible gift and charged ¥40,000. The regression
now models the statutory ¥1,100,000 deduction first, then chooses general or
special rate table. The independent spec compares both branches across a
finite boundary grid; it is not a proof of the whole tax return system.

## D — Result

**Reproduced and corrected at model level.** The current branch computes ¥0 for
the specified ¥1,000,000 input in the eligible and both ineligible cases. The
standalone source audit verifies all four relevant articles in their pinned
snapshots, including SHA-256 and inventory revision status. Targeted Lean
compilation succeeded; full branch gates and CI are being rerun after this
change.

## C — Counterconditions and competing scope

This is not a finding that either statute is defective. `giftTax` remains the
direct model for the narrower art. 21の5 / art. 21の7 slice; `specialGiftTax`
models the calendar-year path that includes art. 70の2の4. A taxable value
above ¥1,100,000 uses different tables when the special-gift conditions hold;
for example, at ¥5,100,000 the ¥1,100,000 deduction leaves ¥4,000,000, producing
¥550,000 under the general table and ¥500,000 under the special table. Other
gifts, the art. 21の6 spousal deduction, and mixed special/general property
have their own statutory rules and are deliberately outside this regression.

## U — Unresolved limits

This slice does not compute art. 21の2 valuations, annual aggregation across
multiple gifts, donor-specific facts, art. 21の6, art. 70の2の5(2)–(6),
special/generic apportionment, filing requirements, or settlement taxation.
Eligibility remains caller-established. No independent adversarial challenge,
official calculator comparison, or human legal review is recorded; the scope
is a finite single-gift computation only.
