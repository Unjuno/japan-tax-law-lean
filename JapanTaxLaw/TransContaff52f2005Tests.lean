import JapanTaxLaw.TransContaff52f2005Spec

namespace JapanTaxLaw.TransContaff52f2005

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaff52f2005
