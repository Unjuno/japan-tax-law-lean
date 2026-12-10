# Independent source-correspondence reviews (module-specific)

### PetroleumGasPartialRefund.lean

- Module: `JapanTaxLaw/PetroleumGasPartialRefund.lean` (+ `Spec`, `Tests`)
- Law: 石油ガス税法施行令 (law id `341CO0000000005`), revision
  `341CO0000000005_20250401_507CO0000000006`, Article 12(3)(2)
- 一次資料: `data/raw/341CO0000000005_20250401_507CO0000000006.law.json`,
  SHA-256 `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`.

**独立再抽出.** Pinned Article 12(3) distinguishes total nonreceipt (item 1)
from partial nonreceipt (item 2). Item 2 multiplies the nonreceived-sales
fraction by taxable gas weight and applies the rate effective on removal from
the filling station. Paragraph 1 separately requires an application, evidence
of justifiable grounds, and both the relevant sales amount and nonreceived
amount for partial nonreceipt.

**照合.** The implementation preserves the fraction and rate as exact
numerator/denominator inputs and models the item 2 multiplication. It does not
apply rounding. Item 1 expressly excludes tax amounts credited/refunded under
other laws; item 2 refers to that item 1 amount through 「同号において同じ」 in
the item 1 parenthetical concerning eligible weight and calculation amount,
but the exact reach of that cross-reference needs legal interpretation. The
module currently does not represent the item 1 exclusion; this is a material
scope limitation and must not be treated as an approved refund amount.

**H (falsifiable).** If the implementation silently capped the sales fraction
at one, an input of `3/2` would not yield the current diagnostic result
`42000/4`; that test documents model behavior, not statutory validity.

**T (reproduction).** Re-extract Article 12 from the pinned JSON and run the
module source audit, Lean Tests module and project CI build.

**D (判定).** PASS only for exact arithmetic on caller-supplied inputs. The
model does not establish that the fraction is statutory, that the amount is
legally refundable, or how the item 1 cross-reference affects item 2. The
updated audit checks application prerequisites and the neighboring exclusion.

**C (competing interpretation).** The parenthetical 「同号において同じ」 can
be read to carry item 1's tax-credit exclusion into item 2; if so, directly
using gross weight × rate overstates the amount. This remains unresolved and
is intentionally not papered over by arithmetic equivalence.

**U (uncertainty).** Ratio construction, eligible-weight derivation, item 1
credit/refund exclusion reach, rounding, approval procedure, historical rates
and cross-law interactions remain outside the model. `LEGAL_REVIEW_PENDING`;
this is not a legal conclusion or whole-article claim.

Reviewed independently by re-extracting the pinned source; no legal opinion
is asserted.

Each section is produced by an ADVERSARIAL reviewer who did not implement the
corresponding module. Reviews are recorded with H/T/D/C/U and are separate
from Lean proof and from human legal review.

### NationalTaxAppealsBranchDeputyAppointmentDelegation.lean

- Module: `JapanTaxLaw/NationalTaxAppealsBranchDeputyAppointmentDelegation.lean`
  (+ `Spec`, `Tests`)
- Law: 国税不服審判所組織令 (`345CO0000000050`), revision
  `345CO0000000050_20010106_412CO0000000307`, Article 2(1).
- Pinned source: `data/raw/345CO0000000050_20010106_412CO0000000307.law.json`,
  SHA-256 `1084c2d40d7dd4535dfdd548819a261dfcf33d50952ab927b2b5db95345cc6da`.

**独立再抽出 (一次資料).** Article 2(1) reads: 「国税不服審判所の支部（以下『支部』
という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、
国税審判官をもつてこれに充てる。」 The source path is the main provision's
Article 2, Paragraph 1, ParagraphSentence, Sentence 1.

**照合.** The canonical model checks three distinct requirements: the branch
is ordinance-designated, the deputy count is exactly one, and the post is
filled with a national tax judge. The independent proposition
`specCompliant` restates all three; the tests include false cases for each
condition and kernel-checked implementation/spec equivalence. The duplicate
`BranchDeputyAppointment` model covers only designation and count, so it is
explicitly noncanonical for this complete sentence.

**H (falsifiable).** If the qualification predicate were omitted, the input
`(designated=true, count=1, filledWithNationalTaxJudge=false)` would satisfy
the model, contradicting 「国税審判官をもつてこれに充てる」; the existing
negative test rejects that input.

**T (reproduction).** Re-extract the pinned Article 2(1) sentence; run the
Article 2 transcription audit and build
`JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegationTests`.

**D (判定).** PASS for the Boolean/count relationship expressed by this
sentence, conditional on caller-supplied ordinance-designation and judge
qualification facts. This is a scoped code/source result, not a legal
determination.

**C (competing interpretation).** 「財務省令で定めるもの」 identifies the
branch set through delegated subordinate legislation; this model does not
infer that set from the decree itself. Article 2(2)'s deputy duties are a
separate normative unit and are not represented by this Article 2(1) model.

**U (uncertainty).** The ordinance's current branch list, actual appointment
records, judge qualification facts, procedural rules, and qualified human
legal review remain outstanding. `LEGAL_REVIEW_PENDING`; no whole-decree or
legal correctness claim.

Independent pinned-source re-extraction completed by a reviewer other than
the module implementer; legal review remains pending.

### FifthWheelGrossWeight.lean

- Module: `JapanTaxLaw/FifthWheelGrossWeight.lean` (+ `Spec`, `Tests`).
- Law: 自動車重量税法施行令 (`346CO0000000275`), revision
  `346CO0000000275_20230101_504CO0000000195`, Article 5(1).
- Pinned source: `data/raw/346CO0000000275_20230101_504CO0000000195.law.json`,
  SHA-256 `6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26`.
- Exact source path: `LawBody[2]/MainProvision/MainProvision[4]/Article:5/Article#5/Paragraph#1/ParagraphSentence/Sentence#1`.

**独立再抽出 (一次資料).** Article 5(1) contains the conditional towing-vehicle
weight rule: subtract the fifth-wheel load recorded as the maximum payload from
the vehicle inspection certificate's gross weight, then add towing weight.
The separate towed-vehicle rule sets its weight to zero under its own stated
conditions; it is not part of this model.

**照合.** The implementation computes `(recorded - fifthWheel) + towing`
with natural-number subtraction. The independent spec uses a case split on
whether the fifth-wheel load exceeds recorded weight, and kernel proof equates
the two. The pinned-source audit checks revision, hash, exact unit fragment,
structural path, and complete Article 5(1) sentence; local Lean boundary tests
cover the subtraction floor and add-back behavior.

**H (falsifiable).** For an established qualifying towing vehicle, the
computed gross weight is `(recorded gross weight − fifth-wheel load) + towing
weight`; if the load is at least the recorded weight, the subtraction floors
at zero before towing weight is added.

**T (reproduction).** Run
`python scripts/ci/source_audit_fifth_wheel_gross_weight.py` and build
`JapanTaxLaw.FifthWheelGrossWeightTests`.

**D (判定).** PASS for the conditional arithmetic slice only. The formula does
not establish the vehicle classification or the underlying statutory facts.

**C (competing interpretation).** The vehicle-category preconditions and the
separate zero-weight rule for the towed vehicle are independent clauses; this
module does not infer or subsume them.

**U (uncertainty).** Vehicle classification, recorded towing-weight derivation,
the fifth-wheel/max-payload equality, other Article 5 rules, downstream tax
assessment, full project CI, and qualified human legal review remain open.
`LEGAL_REVIEW_PENDING`; no whole-article or legal-correctness claim.

### DeemedCapitalGainsCost.lean

- Module: `JapanTaxLaw/DeemedCapitalGainsCost.lean` (+ `Spec`, `Tests`)
- Law: 租税特別措置法 (law id 332AC0000000026), revision
  `332AC0000000026_20261101_507AC0000000013`, art. 31の4(1)
- 一次資料: `data/raw/332AC0000000026_20261101_507AC0000000013.law.json`,
  article `Num=31_4`, SHA-256
  `E6E6013BBC0608C6B48DEA01D50AC847C3E5D094F0420223171FFE1B5CF8D5EE`.

**独立再抽出 (independent re-extraction from the pinned bytes).** The clause
reads: 「個人が昭和二十七年十二月三十一日以前から引き続き所有していた土地等又
は建物等を譲渡した場合…収入金額から控除する取得費は…当該収入金額の百分の五に
相当する金額とする。ただし、当該金額がそれぞれ次の各号に掲げる金額に満たない
ことが証明された場合には、当該各号に掲げる金額とする。」

**照合 (comparison with the independent spec).** `specDeemedCost` requires
`isIndividual && heldSince1952OrEarlier` (柱書), computes
`transferPrice * 5 / 100` (百分の五), and selects
`max(pct5, provenDocumentedCost)` only when `canProveDocumentedCost` is
established (ただし書). The strict inequality 「満たない」 and the equality
case are handled correctly: at equality both branches return the same amount.
`101 → 5` and `1,000,000 → 50,000` were re-checked as boundary/rounding cases.

**H (falsifiable hypothesis).** If the spec inverted the proviso, a proven cost
*below* 5% would be returned instead of 5%; the kernel-decided example at
`(true,true,100_000_000,1_000_000,true) = 5_000_000` would fail.

**T (reproduction).** Re-extract article `31_4` from the pinned JSON above;
run `lake build JapanTaxLaw.DeemedCapitalGainsCostSpec` and the Tests module.

**D (判定).** PASS for the modelled 1項 slice: 柱書要件, 百分の五, ただし書の
選択 and the non-applicable branches agree with 原文. This is not a claim about
the whole article.

**C (competing interpretation).** One could read 「満たない」 as `≤` rather
than `<`; at equality the implemented result is identical, so the
interpretation does not change the amount. 2項の読み替え (山林→土地建物等) is
a separate rule and is outside this slice.

**U (uncertainty).** 二号の「所得税法第三十八条第二項の規定を適用した場合…
取得費とされる金額」 is supplied by the caller (`provenDocumentedCost`) and
所得税法38(2) itself is NOT MODELLED. 2項の準用・読み替え is NOT MODELLED.
Human legal review of the statutory interpretation remains pending.

Reviewed independently of the implementer; no legal conclusion is drawn.

### DiscountBondShareholderRefundArt17Para2Item1.lean

- Module: `JapanTaxLaw/DiscountBondShareholderRefundArt17Para2Item1.lean`
  (+ `Spec`, `Tests`)
- Formula source: `data/raw/337CO0000000227_20260401_508CO0000000083.law.json`,
  law `337CO0000000227`, Article 17(2)(1), raw SHA-256
  `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.
- Ownership-period source: `data/raw/362CO0000000335_20260521_506CO0000000150.law.json`,
  law `362CO0000000335`, Article 3(5)(6), raw SHA-256
  `8b21ff78cd78a30af9f90521756b31c40e33d0fd919481bb90822de542421e18`.

**独立再抽出.** Article 17(2)(1) returns the allocated withholding-tax
amount multiplied by the ownership-period ratio, less 10% of the
period-adjusted shareholder-target gain. The referenced order's Article 3(5)
defines that ratio from holding months (or days for short-term public bonds);
Article 3(6) rounds those month counts and expressly says that when the ratio
exceeds one it is taken as one. This second-pass source review was performed by
a reviewer who did not author the original module.

**照合 / 修正.** The original function accepted any `periodNumerator` and
`periodDenominator`, including `2/1`, so for `withheldTax=100`,
`totalGain=100`, `shareholderGain=100` it returned 180 instead of the capped
one-period result 90. The implementation and independent specification now
require `periodNumerator ≤ periodDenominator`; the API takes the already
normalized fraction and does not derive month counts. The focused Lean Tests
module and pinned-source audit check the valid fraction domain and the
Article 3(6) cap text.

**H (falsifiable).** If a ratio greater than one were still admitted, the
`2/1` example above would produce 180 rather than the statutory cap's 90.

**T (reproduction).** Re-extract both pinned articles; run
`lake build JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1Tests` and
`python scripts/ci/source_audit_discount_bond_shareholder_refund_art17_para2_item1.py`.

**D (判定).** PASS for the Article 17(2)(1) formula over an already normalized
ownership-period fraction. The actual month/day fraction derivation remains a
separate rule and is not computed by this module.

**C (competing interpretation).** The month-count rounding in Article 3(6)
can make an uncapped raw ratio exceed one; the text resolves this by capping
the ratio at one before this formula receives it.

**U (uncertainty).** Article 17(2)(1) eligibility under Act Articles 15(3) and
18(2), tax and gain input derivation, calendrical month/day counting,
application procedure and rounding of the final refund are not modelled here.
`LEGAL_REVIEW_PENDING`; this is not legal advice or a whole-article claim.

Reviewed independently of the original implementer; no legal conclusion is drawn.

### NonpaymentSurcharge.lean

- Module: `JapanTaxLaw/NonpaymentSurcharge.lean` (+ `Spec`, `Tests`)
- Law: 国税通則法 (law id 337AC0000000066), revision
  `337AC0000000066_20261101_507AC0000000013`, art. 67(1)(2)
- 一次資料: `data/raw/337AC0000000066_20261101_507AC0000000013.law.json`,
  article `Num=67`.

**独立再抽出 (independent re-extraction).** 1項: 「…告知に係る税額又はその法定
納期限後に当該告知を受けることなく納付された税額に百分の十の割合を乗じて計算
した金額に相当する不納付加算税を徴収する」。2項: 「…当該国税についての調査が
あつたことにより…告知があるべきことを予知してされたものでないときは…当該納付
された税額に百分の五の割合を乗じて計算した金額とする」。

**照合 (comparison).** `specNonpaymentSurchargeBasic tax = tax * 10 / 100`
corresponds to 百分の十; `specNonpaymentSurchargeReduced tax = tax * 5 / 100`
corresponds to 百分の五. `reduced : Bool` selects 2項 only when the payer did
not foresee the assessment; the caller establishes that fact, as documented.
The implementation uses `TaxRate.applyFloor` while the spec uses an integer
expression — an independent formulation, not an alias.

**H (falsifiable).** If the two rates were swapped, the kernel-decided examples
`100_000 → 10_000` and `100_000 → 5_000` would fail.

**T (reproduction).** Re-extract article 67 from the pinned JSON; run
`lake build JapanTaxLaw.NonpaymentSurchargeSpec` and its Tests module.

**D (判定).** PASS for the modelled rate-selection slice of 1項/2項. This is
not a claim about the whole article.

**C (competing interpretation).** 「予知してされたものでない」 is a
caller-established legal judgement; the model does not decide it. That is a
documented scope boundary, not a rate error.

**U (uncertainty).** 1項但し書 (正当な理由 → この限りでない) and 3項 (政令で定める
場合 + 法定納期限から一月 → 適用しない) are NOT MODELLED; the corresponding
conditions are outside this slice. Human legal review remains pending.

Reviewed independently of the implementer; no legal conclusion is drawn.


### DiscountBondOwnershipRefund.lean

独立再抽出・一次資料照合: `data/raw/337CO0000000227_20260401_508CO0000000083.law.json` の SHA-256 と現行改正を照合し、外国居住者等所得相互免除法施行令17条1項1号の一意な構造パスから全文式を独立抽出した。転記監査判定: FOUND。H/T/D/C/U: H=固定スナップショットSHA-256、T=17条1項1号の構造パス、D=一意の原文断片、C=全文式とモデル対応一致、U=所有期間割合の導出・適格性・徴収制限・端数処理は本モデルの範囲外。これはコード・一次資料の独立照合記録であり、法律専門家による法的意見ではない。`LEGAL_REVIEW_PENDING`。
