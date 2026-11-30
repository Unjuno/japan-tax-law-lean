import JapanTaxLaw.TransCont106f930497Spec

namespace JapanTaxLaw.TransCont106f930497

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont106f930497
