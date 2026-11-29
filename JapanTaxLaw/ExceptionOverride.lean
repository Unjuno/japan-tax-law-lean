import JapanTaxLaw.TaxFinance

/-!
# ExceptionOverride — 5,020 の ただし書（例外）規定

Pinned provisions state an exception to a general rule:
「ただし、…場合は、この限りでない」, 「ただし、…場合には、…できる」.
`withException cond base exceptional` returns the exceptional rule when the
stated condition holds and the base rule otherwise. The condition's factual
determination, the content of both rules and any period/amount arithmetic are
caller-established and NOT MODELLED.
Not legal advice.
-/

namespace JapanTaxLaw.ExceptionOverride

universe u

def withException {α : Type u} (cond : Bool) (base exceptional : α) : α :=
  if cond then exceptional else base

example : withException true "base" "except" = "except" := by decide
example : withException false "base" "except" = "base" := by decide

end JapanTaxLaw.ExceptionOverride
