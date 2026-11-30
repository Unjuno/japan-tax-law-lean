import JapanTaxLaw.TransCont47bfd7c4cbSpec

namespace JapanTaxLaw.TransCont47bfd7c4cb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont47bfd7c4cb
