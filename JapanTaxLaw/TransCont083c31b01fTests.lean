import JapanTaxLaw.TransCont083c31b01fSpec

namespace JapanTaxLaw.TransCont083c31b01f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont083c31b01f
