import JapanTaxLaw.TransCont9b644f6679Spec

namespace JapanTaxLaw.TransCont9b644f6679

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9b644f6679
