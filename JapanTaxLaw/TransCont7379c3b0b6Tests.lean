import JapanTaxLaw.TransCont7379c3b0b6Spec

namespace JapanTaxLaw.TransCont7379c3b0b6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7379c3b0b6
