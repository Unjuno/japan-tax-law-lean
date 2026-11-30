import JapanTaxLaw.TransCont590f22849fSpec

namespace JapanTaxLaw.TransCont590f22849f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont590f22849f
