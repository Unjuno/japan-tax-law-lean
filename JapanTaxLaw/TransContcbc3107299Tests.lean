import JapanTaxLaw.TransContcbc3107299Spec

namespace JapanTaxLaw.TransContcbc3107299

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcbc3107299
