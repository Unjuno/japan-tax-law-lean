import JapanTaxLaw.TransCont50dc41b23cSpec

namespace JapanTaxLaw.TransCont50dc41b23c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont50dc41b23c
