import JapanTaxLaw.TransCont9d3da9be6eSpec

namespace JapanTaxLaw.TransCont9d3da9be6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9d3da9be6e
