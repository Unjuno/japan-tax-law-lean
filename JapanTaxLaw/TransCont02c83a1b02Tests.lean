import JapanTaxLaw.TransCont02c83a1b02Spec

namespace JapanTaxLaw.TransCont02c83a1b02

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont02c83a1b02
