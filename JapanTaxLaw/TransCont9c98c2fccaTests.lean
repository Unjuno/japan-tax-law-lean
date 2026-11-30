import JapanTaxLaw.TransCont9c98c2fccaSpec

namespace JapanTaxLaw.TransCont9c98c2fcca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9c98c2fcca
