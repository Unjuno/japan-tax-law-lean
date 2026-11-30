import JapanTaxLaw.TransCont4c756a3905Spec

namespace JapanTaxLaw.TransCont4c756a3905

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4c756a3905
