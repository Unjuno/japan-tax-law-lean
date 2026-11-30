import JapanTaxLaw.CustomsBoardIPSubcommitteeSpec

/-
# CustomsBoardIPSubcommitteeTests — kernel-decided checks for 関税等不服審査会令 第五条

Closed String/Nat/Bool expressions discharged by `rfl`, `decide`, or a universal
theorem application. Boundary categories: zero index, small positive indices,
and saturating 0/1 indicator results.
-/

namespace JapanTaxLaw.CustomsBoardIPSubcommittee

example : fullName = "関税・知的財産分科会" := rfl
example : shortName = "分科会" := rfl
example : establishedIndex = 0 := rfl

example : isSubcommittee 0 = true := by decide
example : isSubcommittee 1 = false := by decide
example : isSubcommittee 2 = false := by decide

example : indicator 0 = 1 := by decide
example : indicator 1 = 0 := by decide
example : indicator 2 = 0 := by decide

example : fullName = specFullName := agree_full_name
example : shortName = specShortName := agree_short_name
example (n : Nat) : isSubcommittee n = specIsSubcommittee n := agree_is_subcommittee n
example (n : Nat) : indicator n = specIndicator n := agree_indicator n

end JapanTaxLaw.CustomsBoardIPSubcommittee
