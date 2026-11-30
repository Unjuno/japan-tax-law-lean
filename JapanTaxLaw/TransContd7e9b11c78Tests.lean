import JapanTaxLaw.TransContd7e9b11c78Spec

namespace JapanTaxLaw.TransContd7e9b11c78

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7e9b11c78
