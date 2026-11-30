import JapanTaxLaw.TransCont5b0c880d6eSpec

namespace JapanTaxLaw.TransCont5b0c880d6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5b0c880d6e
