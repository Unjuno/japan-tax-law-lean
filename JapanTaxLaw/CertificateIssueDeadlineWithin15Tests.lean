import JapanTaxLaw.CertificateIssueDeadlineWithin15Spec

/-
# CertificateIssueDeadlineWithin15Tests — kernel-decided boundary checks for 証明書発給省令 第二条第四項

Closed Nat/Bool expressions discharged by `by decide`, plus the universal
agreement theorem. Boundary coverage: 0, small input, 14/15/16 around the
statutory literal 15, and a shifted acceptance day.
-/

namespace JapanTaxLaw.CertificateIssueDeadlineWithin15

example : deadlineDays = 15 := rfl
example : specDeadlineDays = 15 := rfl
example : withinDeadline 0 0 = true := by decide
example : withinDeadline 0 5 = true := by decide
example : withinDeadline 0 14 = true := by decide
example : withinDeadline 0 15 = true := by decide
example : withinDeadline 0 16 = false := by decide
example : withinDeadline 5 20 = true := by decide
example : withinDeadline 5 21 = false := by decide
example : withinDeadline 5 4 = false := by decide
example : withinDeadline 0 15 = specWithinDeadline 0 15 := by decide
example (a d : Nat) : withinDeadline a d = specWithinDeadline a d := agree_deadline a d

end JapanTaxLaw.CertificateIssueDeadlineWithin15
