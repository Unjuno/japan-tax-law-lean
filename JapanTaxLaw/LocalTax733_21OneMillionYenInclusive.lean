import JapanTaxLaw.TaxFinance

/-
# LocalTax733_21OneMillionYenInclusive — pinned clause 「拘禁刑若しくは百万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 733_21, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b4e5c9a20bb22a152809e2525e49d209c3b24a50722d97744942626a62c28fc4.
原文逐語: 「拘禁刑若しくは百万円以下」
Scope: ONLY the 百万円以下 (fine of at most 1,000,000 yen in addition to the five-year imprisonment) INCLUSIVE ceiling in 地方税法 art. 733_21(1). The 五年以下 imprisonment, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax733_21OneMillionYenInclusive

open JapanTaxLaw.TaxFinance

/-- 「百万以下」 — statutory threshold literal 1_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_000_000)

end JapanTaxLaw.LocalTax733_21OneMillionYenInclusive
