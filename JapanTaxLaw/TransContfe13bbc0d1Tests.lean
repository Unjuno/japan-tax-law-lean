import JapanTaxLaw.TransContfe13bbc0d1Spec

namespace JapanTaxLaw.TransContfe13bbc0d1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfe13bbc0d1
