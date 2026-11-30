import JapanTaxLaw.TransCont57ff793f5aSpec

namespace JapanTaxLaw.TransCont57ff793f5a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont57ff793f5a
