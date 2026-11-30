import JapanTaxLaw.TransContcaec49e5b1Spec

namespace JapanTaxLaw.TransContcaec49e5b1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcaec49e5b1
