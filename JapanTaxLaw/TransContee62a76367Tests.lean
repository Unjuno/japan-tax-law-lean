import JapanTaxLaw.TransContee62a76367Spec

namespace JapanTaxLaw.TransContee62a76367

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee62a76367
