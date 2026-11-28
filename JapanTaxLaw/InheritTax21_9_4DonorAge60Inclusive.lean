import JapanTaxLaw.TaxFinance

/-
# InheritTax21_9_4DonorAge60Inclusive — pinned clause 「六十歳以上の者からの贈与により財産を取得した場合にその年の中途においてその者の養子となつたこと」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 21_9, paragraph 4.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|fb0b5da85334f82ea042727b53d93e703956aaa7be12d6d19fb6f7b8deb3a9cb.
原文逐語: 「六十歳以上の者からの贈与により財産を取得した場合にその年の中途においてその者の養子となつたこと」
Scope: ONLY the 六十歳以上 (donor aged 60 or over) INCLUSIVE age floor in 相続税法 art. 21_9(4) for the adoptive-heir exception. The 十八歳以上 donee age, the 養子/推定相続人 status and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive

open JapanTaxLaw.TaxFinance

/-- 「六十歳以上」 — statutory threshold literal 60; INCLUSIVE boundary. -/
def inScope (age : Nat) : Prop := 60 <= age

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (age : Nat) : Bool := decide (60 <= age)

end JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive
