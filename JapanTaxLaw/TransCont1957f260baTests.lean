import JapanTaxLaw.TransCont1957f260baSpec

namespace JapanTaxLaw.TransCont1957f260ba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1957f260ba
