import JapanTaxLaw.TransCont7a1a42ed5aSpec

namespace JapanTaxLaw.TransCont7a1a42ed5a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7a1a42ed5a
