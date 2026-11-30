import JapanTaxLaw.TransCont9c0e6902aeSpec

namespace JapanTaxLaw.TransCont9c0e6902ae

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9c0e6902ae
