import JapanTaxLaw.TransCont3a3680aaeeSpec

namespace JapanTaxLaw.TransCont3a3680aaee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3a3680aaee
