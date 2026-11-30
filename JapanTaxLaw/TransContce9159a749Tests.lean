import JapanTaxLaw.TransContce9159a749Spec

namespace JapanTaxLaw.TransContce9159a749

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContce9159a749
