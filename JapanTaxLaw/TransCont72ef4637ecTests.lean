import JapanTaxLaw.TransCont72ef4637ecSpec

namespace JapanTaxLaw.TransCont72ef4637ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont72ef4637ec
