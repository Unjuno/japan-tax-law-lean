import JapanTaxLaw.TransCont589bb6f96bSpec

namespace JapanTaxLaw.TransCont589bb6f96b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont589bb6f96b
