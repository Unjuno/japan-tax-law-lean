import JapanTaxLaw.TransCont3f9e98550dSpec

namespace JapanTaxLaw.TransCont3f9e98550d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3f9e98550d
