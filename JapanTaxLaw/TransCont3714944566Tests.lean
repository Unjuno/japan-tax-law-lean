import JapanTaxLaw.TransCont3714944566Spec

namespace JapanTaxLaw.TransCont3714944566

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3714944566
