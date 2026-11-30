import JapanTaxLaw.TransCont7b5792987bSpec

namespace JapanTaxLaw.TransCont7b5792987b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7b5792987b
