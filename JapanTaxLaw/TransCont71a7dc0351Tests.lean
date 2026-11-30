import JapanTaxLaw.TransCont71a7dc0351Spec

namespace JapanTaxLaw.TransCont71a7dc0351

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont71a7dc0351
