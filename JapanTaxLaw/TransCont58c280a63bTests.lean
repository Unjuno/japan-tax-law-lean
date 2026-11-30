import JapanTaxLaw.TransCont58c280a63bSpec

namespace JapanTaxLaw.TransCont58c280a63b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont58c280a63b
