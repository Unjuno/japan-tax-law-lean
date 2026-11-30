import JapanTaxLaw.TransConta95931e6a2Spec

namespace JapanTaxLaw.TransConta95931e6a2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta95931e6a2
