import JapanTaxLaw.TransCont8625e0313bSpec

namespace JapanTaxLaw.TransCont8625e0313b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8625e0313b
