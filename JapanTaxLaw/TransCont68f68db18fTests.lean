import JapanTaxLaw.TransCont68f68db18fSpec

namespace JapanTaxLaw.TransCont68f68db18f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont68f68db18f
