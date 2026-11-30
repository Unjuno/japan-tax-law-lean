import JapanTaxLaw.TransCont5f1511aaf9Spec

namespace JapanTaxLaw.TransCont5f1511aaf9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5f1511aaf9
