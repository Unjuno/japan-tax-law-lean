import JapanTaxLaw.TransCont7eda0f89eaSpec

namespace JapanTaxLaw.TransCont7eda0f89ea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7eda0f89ea
