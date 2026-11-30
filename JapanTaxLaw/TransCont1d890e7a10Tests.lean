import JapanTaxLaw.TransCont1d890e7a10Spec

namespace JapanTaxLaw.TransCont1d890e7a10

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1d890e7a10
