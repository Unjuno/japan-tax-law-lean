import JapanTaxLaw.TransCont5defa13daaSpec

namespace JapanTaxLaw.TransCont5defa13daa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5defa13daa
