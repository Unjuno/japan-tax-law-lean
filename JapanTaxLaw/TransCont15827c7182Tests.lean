import JapanTaxLaw.TransCont15827c7182Spec

namespace JapanTaxLaw.TransCont15827c7182

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont15827c7182
