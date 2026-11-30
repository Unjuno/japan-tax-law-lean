import JapanTaxLaw.TransCont83187b5fc4Spec

namespace JapanTaxLaw.TransCont83187b5fc4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont83187b5fc4
