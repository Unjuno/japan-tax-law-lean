import JapanTaxLaw.TransCont51d5f8e08eSpec

namespace JapanTaxLaw.TransCont51d5f8e08e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont51d5f8e08e
