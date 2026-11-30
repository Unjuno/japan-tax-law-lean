import JapanTaxLaw.TransCont31fb6eb1ffSpec

namespace JapanTaxLaw.TransCont31fb6eb1ff

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont31fb6eb1ff
