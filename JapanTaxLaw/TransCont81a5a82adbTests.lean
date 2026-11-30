import JapanTaxLaw.TransCont81a5a82adbSpec

namespace JapanTaxLaw.TransCont81a5a82adb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81a5a82adb
