import JapanTaxLaw.TransCont5dcec2c760Spec

namespace JapanTaxLaw.TransCont5dcec2c760

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5dcec2c760
