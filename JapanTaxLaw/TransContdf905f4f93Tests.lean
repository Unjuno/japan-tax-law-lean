import JapanTaxLaw.TransContdf905f4f93Spec

namespace JapanTaxLaw.TransContdf905f4f93

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdf905f4f93
