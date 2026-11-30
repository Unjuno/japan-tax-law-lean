import JapanTaxLaw.TransContb0947e5e49Spec

namespace JapanTaxLaw.TransContb0947e5e49

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb0947e5e49
