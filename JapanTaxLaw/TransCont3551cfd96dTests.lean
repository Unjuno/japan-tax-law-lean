import JapanTaxLaw.TransCont3551cfd96dSpec

namespace JapanTaxLaw.TransCont3551cfd96d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3551cfd96d
