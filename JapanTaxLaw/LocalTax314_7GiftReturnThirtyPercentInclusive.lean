import JapanTaxLaw.TaxFinance

/-
# LocalTax314_7GiftReturnThirtyPercentInclusive — pinned clause 「三十に相当する金額以下であること」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_7, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|459201897a653f7d2bf77d5fb89596c058678f8d30e229b521d563dbbf696b2b.
原文逐語: 「三十に相当する金額以下であること」
Scope: ONLY the 百分の三十 INCLUSIVE ceiling on the 返礼品等 procurement cost ratio (at most 30 percent) in 地方税法 art. 314_7(2); the statutory rate literal 30/100 is exactly the clause rate. Other context is NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十以下」 — statutory threshold literal 30; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 30

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 30)

end JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive
