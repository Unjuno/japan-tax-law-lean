import JapanTaxLaw.TransCont0b9bb680e1Spec

namespace JapanTaxLaw.TransCont0b9bb680e1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0b9bb680e1
