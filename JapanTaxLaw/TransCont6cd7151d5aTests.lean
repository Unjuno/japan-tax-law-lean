import JapanTaxLaw.TransCont6cd7151d5aSpec

namespace JapanTaxLaw.TransCont6cd7151d5a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6cd7151d5a
