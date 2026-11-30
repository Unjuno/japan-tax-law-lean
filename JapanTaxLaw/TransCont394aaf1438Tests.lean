import JapanTaxLaw.TransCont394aaf1438Spec

namespace JapanTaxLaw.TransCont394aaf1438

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont394aaf1438
