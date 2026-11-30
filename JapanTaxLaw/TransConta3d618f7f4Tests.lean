import JapanTaxLaw.TransConta3d618f7f4Spec

namespace JapanTaxLaw.TransConta3d618f7f4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta3d618f7f4
