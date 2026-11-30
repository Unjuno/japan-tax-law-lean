import JapanTaxLaw.TransCont96fec95600Spec

namespace JapanTaxLaw.TransCont96fec95600

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont96fec95600
