import JapanTaxLaw.TransCont54d19e69eeSpec

namespace JapanTaxLaw.TransCont54d19e69ee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54d19e69ee
