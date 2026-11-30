import JapanTaxLaw.TransContedf7443d7aSpec

namespace JapanTaxLaw.TransContedf7443d7a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContedf7443d7a
