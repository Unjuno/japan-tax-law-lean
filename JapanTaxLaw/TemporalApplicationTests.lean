import JapanTaxLaw.TemporalApplicationSpec

/-! Regression tests — old/new boundary, universal partition, independent spec. -/

namespace JapanTaxLaw.TemporalApplication

example : ruleFor 9 10 "old" "new" = "old" := ruleFor_before 9 10 "old" "new" (by decide)
example : ruleFor 10 10 "old" "new" = "new" := ruleFor_boundary 10 "old" "new"
example : ruleFor 11 10 "old" "new" = "new" := ruleFor_from 11 10 "old" "new" (by decide)
example : ruleFor 9 10 "old" "new" = specRuleFor 9 10 "old" "new" := ruleFor_agrees 9 10 "old" "new"
example : ruleFor 9 10 "old" "new" = "old" ∨ ruleFor 9 10 "old" "new" = "new" :=
  ruleFor_partition 9 10 "old" "new"

end JapanTaxLaw.TemporalApplication
