import JapanTaxLaw.TransCont50c23d9cccSpec

namespace JapanTaxLaw.TransCont50c23d9ccc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont50c23d9ccc
