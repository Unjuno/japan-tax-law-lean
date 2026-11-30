import JapanTaxLaw.TransCont4022615bf1Spec

namespace JapanTaxLaw.TransCont4022615bf1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4022615bf1
