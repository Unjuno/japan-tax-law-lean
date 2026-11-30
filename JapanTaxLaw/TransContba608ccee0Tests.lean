import JapanTaxLaw.TransContba608ccee0Spec

namespace JapanTaxLaw.TransContba608ccee0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContba608ccee0
