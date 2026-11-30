import JapanTaxLaw.TransCont59cb50ef74Spec

namespace JapanTaxLaw.TransCont59cb50ef74

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont59cb50ef74
