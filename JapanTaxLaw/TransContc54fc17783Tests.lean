import JapanTaxLaw.TransContc54fc17783Spec

namespace JapanTaxLaw.TransContc54fc17783

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc54fc17783
