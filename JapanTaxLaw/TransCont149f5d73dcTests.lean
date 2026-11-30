import JapanTaxLaw.TransCont149f5d73dcSpec

namespace JapanTaxLaw.TransCont149f5d73dc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont149f5d73dc
