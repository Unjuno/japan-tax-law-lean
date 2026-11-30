import JapanTaxLaw.TransConta715364b65Spec

namespace JapanTaxLaw.TransConta715364b65

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta715364b65
