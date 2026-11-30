import JapanTaxLaw.TransCont21a4dfe6ccSpec

namespace JapanTaxLaw.TransCont21a4dfe6cc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21a4dfe6cc
