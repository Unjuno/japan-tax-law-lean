import JapanTaxLaw.TransCont31c8a0b2f8Spec

namespace JapanTaxLaw.TransCont31c8a0b2f8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont31c8a0b2f8
