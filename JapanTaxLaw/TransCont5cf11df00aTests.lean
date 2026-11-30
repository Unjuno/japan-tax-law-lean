import JapanTaxLaw.TransCont5cf11df00aSpec

namespace JapanTaxLaw.TransCont5cf11df00a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5cf11df00a
