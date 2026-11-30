import JapanTaxLaw.TransContf96e817662Spec

namespace JapanTaxLaw.TransContf96e817662

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf96e817662
