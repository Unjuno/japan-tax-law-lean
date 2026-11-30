import JapanTaxLaw.TransCont19484546bcSpec

namespace JapanTaxLaw.TransCont19484546bc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont19484546bc
