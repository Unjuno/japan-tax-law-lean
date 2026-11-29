import JapanTaxLaw.ExceptionOverrideSpec

/-! Regression tests — exception boundary, partition, idempotence, non-vacuity. -/

namespace JapanTaxLaw.ExceptionOverride

example : withException true "b" "e" = "e" := exception_true "b" "e"
example : withException false "b" "e" = "b" := exception_false "b" "e"
example : withException true "b" "e" = specException true "b" "e" := exception_agrees true "b" "e"
example : withException true (withException true "b" "e") "e" = withException true "b" "e" :=
  exception_idempotent true "b" "e"
example : withException false "b" "e" = "b" ∨ withException false "b" "e" = "e" :=
  exception_partition false "b" "e"

end JapanTaxLaw.ExceptionOverride
