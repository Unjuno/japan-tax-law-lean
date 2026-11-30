import JapanTaxLaw.TransCont84f8490755Spec

namespace JapanTaxLaw.TransCont84f8490755

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84f8490755
