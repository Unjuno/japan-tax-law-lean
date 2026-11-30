import JapanTaxLaw.TransCont057c6d581cSpec

namespace JapanTaxLaw.TransCont057c6d581c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont057c6d581c
