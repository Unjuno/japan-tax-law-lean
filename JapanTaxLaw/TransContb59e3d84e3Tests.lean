import JapanTaxLaw.TransContb59e3d84e3Spec

namespace JapanTaxLaw.TransContb59e3d84e3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb59e3d84e3
