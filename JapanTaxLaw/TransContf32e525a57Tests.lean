import JapanTaxLaw.TransContf32e525a57Spec

namespace JapanTaxLaw.TransContf32e525a57

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf32e525a57
