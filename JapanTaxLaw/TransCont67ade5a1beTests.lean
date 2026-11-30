import JapanTaxLaw.TransCont67ade5a1beSpec

namespace JapanTaxLaw.TransCont67ade5a1be

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont67ade5a1be
