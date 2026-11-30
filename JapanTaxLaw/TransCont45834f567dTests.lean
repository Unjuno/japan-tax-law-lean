import JapanTaxLaw.TransCont45834f567dSpec

namespace JapanTaxLaw.TransCont45834f567d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont45834f567d
