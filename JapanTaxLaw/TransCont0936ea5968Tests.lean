import JapanTaxLaw.TransCont0936ea5968Spec

namespace JapanTaxLaw.TransCont0936ea5968

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0936ea5968
