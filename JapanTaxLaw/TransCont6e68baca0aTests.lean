import JapanTaxLaw.TransCont6e68baca0aSpec

namespace JapanTaxLaw.TransCont6e68baca0a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6e68baca0a
