import JapanTaxLaw.TransContba6a315f38Spec

namespace JapanTaxLaw.TransContba6a315f38

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContba6a315f38
