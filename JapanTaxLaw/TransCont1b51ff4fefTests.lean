import JapanTaxLaw.TransCont1b51ff4fefSpec

namespace JapanTaxLaw.TransCont1b51ff4fef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1b51ff4fef
