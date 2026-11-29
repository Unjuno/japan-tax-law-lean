import JapanTaxLaw.TaxFinance

/-
# LocalTax733_25TwoInclusive — pinned clause 「した者は、二年以下の拘」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 733_25, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ac0583e69f8cad36c80b121cce29e94f0ce6ca4f1ee33ba8df06b84cf3206884.
原文逐語: 「した者は、二年以下の拘」
Scope: ONLY the 二以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 733_25(3). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax733_25TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax733_25TwoInclusive
