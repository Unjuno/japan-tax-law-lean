import JapanTaxLaw.TransCont51aeb9c62dSpec

namespace JapanTaxLaw.TransCont51aeb9c62d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont51aeb9c62d
