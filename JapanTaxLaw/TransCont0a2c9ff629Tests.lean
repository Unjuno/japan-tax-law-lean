import JapanTaxLaw.TransCont0a2c9ff629Spec

namespace JapanTaxLaw.TransCont0a2c9ff629

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0a2c9ff629
