import JapanTaxLaw.TransCont22398fce3eSpec

namespace JapanTaxLaw.TransCont22398fce3e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont22398fce3e
