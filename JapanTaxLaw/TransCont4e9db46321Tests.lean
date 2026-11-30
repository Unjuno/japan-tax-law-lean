import JapanTaxLaw.TransCont4e9db46321Spec

namespace JapanTaxLaw.TransCont4e9db46321

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4e9db46321
