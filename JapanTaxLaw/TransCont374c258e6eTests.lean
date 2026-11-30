import JapanTaxLaw.TransCont374c258e6eSpec

namespace JapanTaxLaw.TransCont374c258e6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont374c258e6e
