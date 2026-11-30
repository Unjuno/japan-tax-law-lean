import JapanTaxLaw.TransCont4d79297b01Spec

namespace JapanTaxLaw.TransCont4d79297b01

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4d79297b01
