import JapanTaxLaw.TransCont77d2541a9dSpec

namespace JapanTaxLaw.TransCont77d2541a9d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont77d2541a9d
