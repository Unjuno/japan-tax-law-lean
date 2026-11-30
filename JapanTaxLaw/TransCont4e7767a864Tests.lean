import JapanTaxLaw.TransCont4e7767a864Spec

namespace JapanTaxLaw.TransCont4e7767a864

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4e7767a864
