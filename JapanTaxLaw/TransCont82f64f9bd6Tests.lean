import JapanTaxLaw.TransCont82f64f9bd6Spec

namespace JapanTaxLaw.TransCont82f64f9bd6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont82f64f9bd6
