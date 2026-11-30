import JapanTaxLaw.TransCont364859cfb5Spec

namespace JapanTaxLaw.TransCont364859cfb5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont364859cfb5
