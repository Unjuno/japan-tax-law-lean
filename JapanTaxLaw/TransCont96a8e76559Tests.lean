import JapanTaxLaw.TransCont96a8e76559Spec

namespace JapanTaxLaw.TransCont96a8e76559

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont96a8e76559
