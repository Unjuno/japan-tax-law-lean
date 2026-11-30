import JapanTaxLaw.TransConte2c74dd8e3Spec

namespace JapanTaxLaw.TransConte2c74dd8e3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte2c74dd8e3
