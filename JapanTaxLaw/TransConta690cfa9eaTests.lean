import JapanTaxLaw.TransConta690cfa9eaSpec

namespace JapanTaxLaw.TransConta690cfa9ea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta690cfa9ea
