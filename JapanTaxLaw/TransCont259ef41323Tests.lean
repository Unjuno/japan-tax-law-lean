import JapanTaxLaw.TransCont259ef41323Spec

namespace JapanTaxLaw.TransCont259ef41323

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont259ef41323
