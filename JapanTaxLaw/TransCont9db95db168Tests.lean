import JapanTaxLaw.TransCont9db95db168Spec

namespace JapanTaxLaw.TransCont9db95db168

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9db95db168
