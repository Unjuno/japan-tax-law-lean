import JapanTaxLaw.TransCont9e3f1ea37bSpec

namespace JapanTaxLaw.TransCont9e3f1ea37b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9e3f1ea37b
