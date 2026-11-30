import JapanTaxLaw.TransCont7dff9a3c02Spec

namespace JapanTaxLaw.TransCont7dff9a3c02

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7dff9a3c02
