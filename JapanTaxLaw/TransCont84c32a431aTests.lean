import JapanTaxLaw.TransCont84c32a431aSpec

namespace JapanTaxLaw.TransCont84c32a431a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84c32a431a
