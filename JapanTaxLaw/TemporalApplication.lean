import JapanTaxLaw.TaxFinance

/-!
# TemporalApplication — 4,667 の 経過措置（従前の例による）規定

Pinned transitional provisions select the OLD rule for acts before an effective
date and the NEW rule for acts on or after it:
「施行日前に…については、なお従前の例による」.
`ruleFor eventDay effectiveDay oldRule newRule` implements that selection.
Days are caller-established natural-number day indices; the identity of the old
and new rules, and any exception to the boundary, are NOT MODELLED.
Not legal advice.
-/

namespace JapanTaxLaw.TemporalApplication

universe u

def ruleFor {α : Type u} (eventDay effectiveDay : Nat) (oldRule newRule : α) : α :=
  if eventDay < effectiveDay then oldRule else newRule

example : ruleFor 9 10 "old" "new" = "old" := by decide
example : ruleFor 10 10 "old" "new" = "new" := by decide
example : ruleFor 11 10 "old" "new" = "new" := by decide

end JapanTaxLaw.TemporalApplication
