import JapanTaxLaw.TransCont609af2af3cSpec

namespace JapanTaxLaw.TransCont609af2af3c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont609af2af3c
