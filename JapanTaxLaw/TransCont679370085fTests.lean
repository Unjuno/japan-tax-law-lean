import JapanTaxLaw.TransCont679370085fSpec

namespace JapanTaxLaw.TransCont679370085f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont679370085f
