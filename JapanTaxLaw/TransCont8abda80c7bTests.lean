import JapanTaxLaw.TransCont8abda80c7bSpec

namespace JapanTaxLaw.TransCont8abda80c7b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8abda80c7b
