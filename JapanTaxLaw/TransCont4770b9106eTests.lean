import JapanTaxLaw.TransCont4770b9106eSpec

namespace JapanTaxLaw.TransCont4770b9106e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4770b9106e
