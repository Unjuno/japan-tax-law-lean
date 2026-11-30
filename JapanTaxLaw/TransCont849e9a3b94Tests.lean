import JapanTaxLaw.TransCont849e9a3b94Spec

namespace JapanTaxLaw.TransCont849e9a3b94

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont849e9a3b94
