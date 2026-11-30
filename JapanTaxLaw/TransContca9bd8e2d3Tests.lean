import JapanTaxLaw.TransContca9bd8e2d3Spec

namespace JapanTaxLaw.TransContca9bd8e2d3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContca9bd8e2d3
