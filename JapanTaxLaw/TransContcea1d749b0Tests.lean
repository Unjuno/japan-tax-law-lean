import JapanTaxLaw.TransContcea1d749b0Spec

namespace JapanTaxLaw.TransContcea1d749b0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcea1d749b0
