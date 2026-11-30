import JapanTaxLaw.TransCont5a252517eeSpec

namespace JapanTaxLaw.TransCont5a252517ee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5a252517ee
