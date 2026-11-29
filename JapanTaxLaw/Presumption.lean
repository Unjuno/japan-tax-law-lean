import JapanTaxLaw.Verdict

/-!
# Presumption — 推定規定（推定相続人・該当しないものと推定する等）

Pinned provisions state a rebuttable presumption: 「…に該当しないものと
推定する」, 「通常到達すべきであつた時に送達があつたものと推定する」.
`presume v fallback` applies the presumed value only when the fact is
undetermined (`unknown`); an established `yes`/`no` or a `conflict` is never
overridden. The underlying fact determination is caller-established and NOT
MODELLED. Not legal advice.
-/

namespace JapanTaxLaw.Presumption

open JapanTaxLaw

def presume (v fallback : Verdict) : Verdict :=
  match v with
  | .unknown => fallback
  | .yes => .yes
  | .no => .no
  | .conflict => .conflict

example : presume .unknown .yes = .yes := by decide
example : presume .no .yes = .no := by decide
example : presume .yes .no = .yes := by decide

end JapanTaxLaw.Presumption
