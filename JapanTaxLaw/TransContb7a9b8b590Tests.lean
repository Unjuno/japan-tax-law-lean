import JapanTaxLaw.TransContb7a9b8b590Spec

namespace JapanTaxLaw.TransContb7a9b8b590

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb7a9b8b590
