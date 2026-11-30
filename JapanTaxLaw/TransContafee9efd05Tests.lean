import JapanTaxLaw.TransContafee9efd05Spec

namespace JapanTaxLaw.TransContafee9efd05

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContafee9efd05
