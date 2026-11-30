import JapanTaxLaw.TransCont107ca9c8fdSpec

namespace JapanTaxLaw.TransCont107ca9c8fd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont107ca9c8fd
