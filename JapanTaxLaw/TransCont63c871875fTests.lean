import JapanTaxLaw.TransCont63c871875fSpec

namespace JapanTaxLaw.TransCont63c871875f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont63c871875f
