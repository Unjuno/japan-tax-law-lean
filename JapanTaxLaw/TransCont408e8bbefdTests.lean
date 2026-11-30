import JapanTaxLaw.TransCont408e8bbefdSpec

namespace JapanTaxLaw.TransCont408e8bbefd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont408e8bbefd
