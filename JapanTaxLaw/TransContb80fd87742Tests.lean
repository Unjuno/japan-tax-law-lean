import JapanTaxLaw.TransContb80fd87742Spec

namespace JapanTaxLaw.TransContb80fd87742

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb80fd87742
