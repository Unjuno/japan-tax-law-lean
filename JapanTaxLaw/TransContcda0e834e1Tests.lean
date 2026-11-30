import JapanTaxLaw.TransContcda0e834e1Spec

namespace JapanTaxLaw.TransContcda0e834e1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcda0e834e1
