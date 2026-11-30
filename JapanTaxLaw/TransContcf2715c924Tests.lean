import JapanTaxLaw.TransContcf2715c924Spec

namespace JapanTaxLaw.TransContcf2715c924

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcf2715c924
