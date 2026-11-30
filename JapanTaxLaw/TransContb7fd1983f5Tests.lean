import JapanTaxLaw.TransContb7fd1983f5Spec

namespace JapanTaxLaw.TransContb7fd1983f5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb7fd1983f5
