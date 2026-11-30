import JapanTaxLaw.TransCont80cb4681caSpec

namespace JapanTaxLaw.TransCont80cb4681ca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont80cb4681ca
