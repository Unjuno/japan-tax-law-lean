import JapanTaxLaw.TransCont681f07f461Spec

namespace JapanTaxLaw.TransCont681f07f461

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont681f07f461
