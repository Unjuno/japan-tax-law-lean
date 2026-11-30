import JapanTaxLaw.TransCont3c2a49c0c8Spec

namespace JapanTaxLaw.TransCont3c2a49c0c8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3c2a49c0c8
