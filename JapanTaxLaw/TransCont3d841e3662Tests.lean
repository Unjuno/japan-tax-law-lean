import JapanTaxLaw.TransCont3d841e3662Spec

namespace JapanTaxLaw.TransCont3d841e3662

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3d841e3662
