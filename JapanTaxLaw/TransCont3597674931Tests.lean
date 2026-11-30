import JapanTaxLaw.TransCont3597674931Spec

namespace JapanTaxLaw.TransCont3597674931

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3597674931
