import JapanTaxLaw.TransCont178819f888Spec

namespace JapanTaxLaw.TransCont178819f888

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont178819f888
