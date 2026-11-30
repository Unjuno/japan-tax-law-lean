import JapanTaxLaw.TransContf87b0aef8cSpec

namespace JapanTaxLaw.TransContf87b0aef8c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf87b0aef8c
