import JapanTaxLaw.TransCont085b284e5eSpec

namespace JapanTaxLaw.TransCont085b284e5e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont085b284e5e
