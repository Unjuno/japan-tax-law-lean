import JapanTaxLaw.TransCont9e5e63d64dSpec

namespace JapanTaxLaw.TransCont9e5e63d64d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9e5e63d64d
