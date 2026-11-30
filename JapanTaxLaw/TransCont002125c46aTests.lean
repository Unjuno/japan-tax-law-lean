import JapanTaxLaw.TransCont002125c46aSpec

namespace JapanTaxLaw.TransCont002125c46a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont002125c46a
