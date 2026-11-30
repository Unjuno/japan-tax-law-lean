import JapanTaxLaw.TransCont826c07b089Spec

namespace JapanTaxLaw.TransCont826c07b089

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont826c07b089
