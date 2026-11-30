import JapanTaxLaw.TransCont689479f0fdSpec

namespace JapanTaxLaw.TransCont689479f0fd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont689479f0fd
