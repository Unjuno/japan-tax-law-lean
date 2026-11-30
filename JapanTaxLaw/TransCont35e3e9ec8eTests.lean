import JapanTaxLaw.TransCont35e3e9ec8eSpec

namespace JapanTaxLaw.TransCont35e3e9ec8e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont35e3e9ec8e
