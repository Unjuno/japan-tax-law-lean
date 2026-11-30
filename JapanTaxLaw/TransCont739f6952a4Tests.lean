import JapanTaxLaw.TransCont739f6952a4Spec

namespace JapanTaxLaw.TransCont739f6952a4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont739f6952a4
