import JapanTaxLaw.TransCont89d5e05e4eSpec

namespace JapanTaxLaw.TransCont89d5e05e4e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont89d5e05e4e
