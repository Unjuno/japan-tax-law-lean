import JapanTaxLaw.TransCont1b886de992Spec

namespace JapanTaxLaw.TransCont1b886de992

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1b886de992
