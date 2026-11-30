import JapanTaxLaw.TransCont16fc42ba9aSpec

namespace JapanTaxLaw.TransCont16fc42ba9a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont16fc42ba9a
