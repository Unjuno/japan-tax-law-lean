import JapanTaxLaw.TransCont814b3fa014Spec

namespace JapanTaxLaw.TransCont814b3fa014

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont814b3fa014
