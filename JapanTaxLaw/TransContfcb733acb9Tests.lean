import JapanTaxLaw.TransContfcb733acb9Spec

namespace JapanTaxLaw.TransContfcb733acb9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfcb733acb9
