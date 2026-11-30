import JapanTaxLaw.TransContecc77c9159Spec

namespace JapanTaxLaw.TransContecc77c9159

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContecc77c9159
