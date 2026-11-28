import JapanTaxLaw.TaxFinance

/-
# LocalTax144_41FineExcess10MStrict — pinned clause 「当該各項の罰金の額は、当該各項の規定にかかわらず、千万円を超える額でその納入しなかつた金額、免れた税額又は還付を受けた金額に相当する額以下の額とすることができる。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 144_41, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|f696b37841b62e958f180dc7b5f7c653a65b30b991f16bb531cc54013131f3da.
原文逐語: 「当該各項の罰金の額は、当該各項の規定にかかわらず、千万円を超える額でその納入しなかつた金額、免れた税額又は還付を受けた金額に相当する額以下の額とすることができる。」
Scope: ONLY the 千万円を超える (unpaid, evaded or refunded amount exceeding 10,000,000 yen) STRICT floor in 地方税法 art. 144_41(4) for the enhanced fine ceiling. The 情状により discretion, the 額以下 cap and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax144_41FineExcess10MStrict

open JapanTaxLaw.TaxFinance

/-- 「千万円を超える」 — statutory threshold literal 10_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 10_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (10_000_000 < amount)

end JapanTaxLaw.LocalTax144_41FineExcess10MStrict
