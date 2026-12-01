import JapanTaxLaw.TaxFinance

/-
# CapitalHundredMillionThreshold — 防衛特別法人税省令 第五条（資本金一億円超の法人）

Pinned source:
  Law id: 507M60000040031
  Official title: 防衛特別法人税に関する省令
  Law type: Ministry of Finance Ordinance (省令)
  Revision: 507M60000040031_20260414_508M60000040042
  Raw snapshot: data/raw/507M60000040031_20260414_508M60000040042.law.json
  sha256: a212171b4c3150bff23bd04f2f8b84f9de9253257d0528bdb1ece51116f05f82
  Statutory article: 第五条 (attr.Num = "5")
  Normative unit id: NORM|6a32cc38f4199ea1381c65580926a425fa5e0a8fef86225517e64d4347a89230

原文逐語（pinned, 一字一句改変なし, EXCEPTION, verbatim-unique in whole law）:
  「その設立の時における資本金の額又は出資金の額が一億円を超える法人（公益法人等（法人税法第二条第六号に規定する公益法人等をいう。次号及び第三号において同じ。）を除く。）」

Variable contract:
  `capital : Nat` — 設立の時における資本金の額又は出資金の額, unit 円,
  domain Nat. `publicInterest : Bool` — true if the corporation is a
  公益法人等 as defined in 法人税法第二条第六号 (caller-established).
  The provision picks out corporations with `capital > 100,000,000` 円
  that are NOT 公益法人等. The law's 一億円 threshold is strict ("超える"),
  so exactly 100,000,000 is excluded.

Scope: ONLY this capital/exclusion predicate. Other items of 第五条 and the
substantive special tax computation are NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.CapitalHundredMillionThreshold

/-- 一億円 = 100,000,000 (円, Nat). -/
def capitalThreshold : Nat := 100_000_000

/-- 一億円を超える非公益法人等か。 -/
def exceedsThreshold (capital : Nat) (publicInterest : Bool) : Bool :=
  decide (capitalThreshold < capital) && !publicInterest

theorem at_threshold_excluded : exceedsThreshold 100_000_000 false = false := by decide
theorem just_above_included : exceedsThreshold 100_000_001 false = true := by decide
theorem below_excluded : exceedsThreshold 99_999_999 false = false := by decide
theorem public_interest_excluded : exceedsThreshold 100_000_001 true = false := by decide

end JapanTaxLaw.CapitalHundredMillionThreshold
