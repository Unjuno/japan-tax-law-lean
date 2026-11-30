import JapanTaxLaw.TransCont4869dd772eSpec

namespace JapanTaxLaw.TransCont4869dd772e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4869dd772e
