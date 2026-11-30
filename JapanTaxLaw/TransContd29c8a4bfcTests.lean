import JapanTaxLaw.TransContd29c8a4bfcSpec

namespace JapanTaxLaw.TransContd29c8a4bfc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd29c8a4bfc
