import JapanTaxLaw.TransContfc57de4e85Spec

namespace JapanTaxLaw.TransContfc57de4e85

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfc57de4e85
