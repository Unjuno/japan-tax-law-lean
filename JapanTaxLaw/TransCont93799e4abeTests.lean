import JapanTaxLaw.TransCont93799e4abeSpec

namespace JapanTaxLaw.TransCont93799e4abe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont93799e4abe
