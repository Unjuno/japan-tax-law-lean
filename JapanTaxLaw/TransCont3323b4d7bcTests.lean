import JapanTaxLaw.TransCont3323b4d7bcSpec

namespace JapanTaxLaw.TransCont3323b4d7bc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3323b4d7bc
