import JapanTaxLaw.TransCont43b68e3355Spec

namespace JapanTaxLaw.TransCont43b68e3355

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont43b68e3355
