import JapanTaxLaw.TransCont093b64540eSpec

namespace JapanTaxLaw.TransCont093b64540e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont093b64540e
