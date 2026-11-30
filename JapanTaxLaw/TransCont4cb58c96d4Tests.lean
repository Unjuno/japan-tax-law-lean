import JapanTaxLaw.TransCont4cb58c96d4Spec

namespace JapanTaxLaw.TransCont4cb58c96d4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4cb58c96d4
