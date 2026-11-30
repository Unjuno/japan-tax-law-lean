import JapanTaxLaw.TransCont10d614a11aSpec

namespace JapanTaxLaw.TransCont10d614a11a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont10d614a11a
