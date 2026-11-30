import JapanTaxLaw.TransCont2910c43cceSpec

namespace JapanTaxLaw.TransCont2910c43cce

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2910c43cce
