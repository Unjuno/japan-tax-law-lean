import JapanTaxLaw.TransCont413056f1a4Spec

namespace JapanTaxLaw.TransCont413056f1a4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont413056f1a4
