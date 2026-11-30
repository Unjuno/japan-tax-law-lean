import JapanTaxLaw.TransCont07024e45ffSpec

namespace JapanTaxLaw.TransCont07024e45ff

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont07024e45ff
