import JapanTaxLaw.TransCont45c8dd3d86Spec

namespace JapanTaxLaw.TransCont45c8dd3d86

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont45c8dd3d86
