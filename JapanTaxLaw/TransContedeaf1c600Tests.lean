import JapanTaxLaw.TransContedeaf1c600Spec

namespace JapanTaxLaw.TransContedeaf1c600

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContedeaf1c600
