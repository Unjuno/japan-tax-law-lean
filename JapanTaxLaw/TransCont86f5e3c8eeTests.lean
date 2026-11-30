import JapanTaxLaw.TransCont86f5e3c8eeSpec

namespace JapanTaxLaw.TransCont86f5e3c8ee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont86f5e3c8ee
