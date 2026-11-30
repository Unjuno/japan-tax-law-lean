import JapanTaxLaw.TransCont28a5ba1ebcSpec

namespace JapanTaxLaw.TransCont28a5ba1ebc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont28a5ba1ebc
