import JapanTaxLaw.TransCont24c969178fSpec

namespace JapanTaxLaw.TransCont24c969178f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont24c969178f
