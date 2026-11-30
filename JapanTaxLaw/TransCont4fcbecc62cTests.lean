import JapanTaxLaw.TransCont4fcbecc62cSpec

namespace JapanTaxLaw.TransCont4fcbecc62c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4fcbecc62c
