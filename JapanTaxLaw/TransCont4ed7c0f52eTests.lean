import JapanTaxLaw.TransCont4ed7c0f52eSpec

namespace JapanTaxLaw.TransCont4ed7c0f52e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4ed7c0f52e
