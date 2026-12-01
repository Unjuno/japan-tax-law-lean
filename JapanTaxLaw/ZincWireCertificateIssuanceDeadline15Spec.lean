import JapanTaxLaw.ZincWireCertificateIssuanceDeadline15

/-
# ZincWireCertificateIssuanceDeadline15Spec — 溶融亜鉛めっき鉄線証明書発給省令 2(4) の独立定式

Pinned: law 504M60000400091, revision 504M60000400091_20221208_000000000000000,
Article 2 Paragraph 4; needle 「…受理した日から十五日以内にするものとする」.

Independent restatement: issuance must occur on or after acceptance and no more
than fifteen days later. Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.ZincWireCertificateIssuanceDeadline15

/-- 独立定式: 十五 = 15。 -/
def specLimit : Nat := 15

/-- 独立定式: 受理日 <= 交付日 && 差 <= 15。 -/
def specWithin (acceptDay issueDay : Nat) : Bool :=
  acceptDay <= issueDay && issueDay - acceptDay <= specLimit

theorem agreeLimit : dayLimit = specLimit := by
  unfold dayLimit specLimit
  rfl

theorem agreeWithin (acceptDay issueDay : Nat) :
    within15 acceptDay issueDay = specWithin acceptDay issueDay := by
  unfold within15 specWithin
  rw [agreeLimit]

example : specWithin 0 15 = true := by decide
example : specWithin 0 16 = false := by decide
example : specWithin 10 9 = false := by decide

end JapanTaxLaw.ZincWireCertificateIssuanceDeadline15
