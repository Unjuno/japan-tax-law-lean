import JapanTaxLaw.TransConteab0e27aefSpec

namespace JapanTaxLaw.TransConteab0e27aef

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteab0e27aef
