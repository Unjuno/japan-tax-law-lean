import JapanTaxLaw.TransCont0d10b65407Spec

namespace JapanTaxLaw.TransCont0d10b65407

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0d10b65407
