import JapanTaxLaw.TransCont8efbf5193aSpec

namespace JapanTaxLaw.TransCont8efbf5193a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8efbf5193a
