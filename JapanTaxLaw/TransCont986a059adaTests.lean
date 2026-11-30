import JapanTaxLaw.TransCont986a059adaSpec

namespace JapanTaxLaw.TransCont986a059ada

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont986a059ada
