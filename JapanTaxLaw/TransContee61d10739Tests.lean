import JapanTaxLaw.TransContee61d10739Spec

namespace JapanTaxLaw.TransContee61d10739

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee61d10739
