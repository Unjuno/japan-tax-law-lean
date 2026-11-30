import JapanTaxLaw.TransContccaf1de4cdSpec

namespace JapanTaxLaw.TransContccaf1de4cd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContccaf1de4cd
