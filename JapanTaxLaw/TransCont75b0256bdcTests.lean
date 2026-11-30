import JapanTaxLaw.TransCont75b0256bdcSpec

namespace JapanTaxLaw.TransCont75b0256bdc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont75b0256bdc
