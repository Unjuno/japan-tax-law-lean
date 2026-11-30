import JapanTaxLaw.TransCont26c2c8bf09Spec

namespace JapanTaxLaw.TransCont26c2c8bf09

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont26c2c8bf09
