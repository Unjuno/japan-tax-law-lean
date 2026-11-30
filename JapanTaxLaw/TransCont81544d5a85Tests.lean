import JapanTaxLaw.TransCont81544d5a85Spec

namespace JapanTaxLaw.TransCont81544d5a85

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81544d5a85
