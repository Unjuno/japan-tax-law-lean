import JapanTaxLaw.TaxFinance

/-
# LocalTax419InspectionAtLeast20DaysInclusive — pinned clause 「市町村長は、第四項の規定によつて、土地価格等縦覧帳簿又は家屋価格等縦覧帳簿を作成した場合においては、その作成の日から二十日以上の期間、その指定する場所において、当該土地価格等縦覧帳簿若しくはその写し（当該土地価格等縦覧帳簿の作成が前項の規定により電磁的記録の作成をもつて行われている場合にあつては、当該土地価格等縦覧帳簿に記録をされている事項を記載した書類。次項において同じ。）を当該市町村内に所在する土地に対して課する固定資産税の納税者の縦覧に供し、又は家屋価格等縦覧帳簿若しく」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 419, paragraph 6.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|3f25fa5b9e25ea283247de01bc1e984d8dfe78c5faf770835212e12483aa2d48.
原文逐語: 「市町村長は、第四項の規定によつて、土地価格等縦覧帳簿又は家屋価格等縦覧帳簿を作成した場合においては、その作成の日から二十日以上の期間、その指定する場所において、当該土地価格等縦覧帳簿若しくはその写し（当該土地価格等縦覧帳簿の作成が前項の規定により電磁的記録の作成をもつて行われている場合にあつては、当該土地価格等縦覧帳簿に記録をされている事項を記載した書類。次項において同じ。）を当該市町村内に所在する土地に対して課する固定資産税の納税者の縦覧に供し、又は家屋価格等縦覧帳簿若しく」
Scope: ONLY the 二十日以上 (twenty or more days) INCLUSIVE public-inspection period from the preparation date in 地方税法 art. 419(6). The 第四項 preparation condition, the 電磁的記録 book substitute, the 土地/家屋 fixed-asset taxpayer inspection duty and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive

open JapanTaxLaw.TaxFinance

/-- 「二十日以上」 — statutory threshold literal 20; INCLUSIVE boundary. -/
def inScope (days : Nat) : Prop := 20 <= days

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (days : Nat) : Bool := decide (20 <= days)

end JapanTaxLaw.LocalTax419InspectionAtLeast20DaysInclusive
