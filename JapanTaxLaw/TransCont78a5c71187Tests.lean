import JapanTaxLaw.TransCont78a5c71187Spec

namespace JapanTaxLaw.TransCont78a5c71187

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont78a5c71187
