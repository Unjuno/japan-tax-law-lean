import JapanTaxLaw.TransCont87731609fbSpec

namespace JapanTaxLaw.TransCont87731609fb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont87731609fb
