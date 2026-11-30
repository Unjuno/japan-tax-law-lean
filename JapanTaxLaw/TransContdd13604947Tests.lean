import JapanTaxLaw.TransContdd13604947Spec

namespace JapanTaxLaw.TransContdd13604947

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdd13604947
