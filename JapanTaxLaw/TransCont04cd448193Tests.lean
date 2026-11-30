import JapanTaxLaw.TransCont04cd448193Spec

namespace JapanTaxLaw.TransCont04cd448193

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont04cd448193
