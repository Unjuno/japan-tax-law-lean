import JapanTaxLaw.TransCont64e3b5b0daSpec

namespace JapanTaxLaw.TransCont64e3b5b0da

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont64e3b5b0da
