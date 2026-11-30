import JapanTaxLaw.TransCont983fe822cfSpec

namespace JapanTaxLaw.TransCont983fe822cf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont983fe822cf
