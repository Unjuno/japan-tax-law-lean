import JapanTaxLaw.TransCont4058a0b983Spec

namespace JapanTaxLaw.TransCont4058a0b983

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4058a0b983
