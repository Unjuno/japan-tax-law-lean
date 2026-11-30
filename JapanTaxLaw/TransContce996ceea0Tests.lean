import JapanTaxLaw.TransContce996ceea0Spec

namespace JapanTaxLaw.TransContce996ceea0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContce996ceea0
