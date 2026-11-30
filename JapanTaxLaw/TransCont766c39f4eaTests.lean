import JapanTaxLaw.TransCont766c39f4eaSpec

namespace JapanTaxLaw.TransCont766c39f4ea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont766c39f4ea
