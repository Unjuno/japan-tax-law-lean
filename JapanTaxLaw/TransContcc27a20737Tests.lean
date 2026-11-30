import JapanTaxLaw.TransContcc27a20737Spec

namespace JapanTaxLaw.TransContcc27a20737

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcc27a20737
