import JapanTaxLaw.TransConte35bb302c6Spec

namespace JapanTaxLaw.TransConte35bb302c6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte35bb302c6
