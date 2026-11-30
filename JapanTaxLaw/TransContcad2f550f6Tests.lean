import JapanTaxLaw.TransContcad2f550f6Spec

namespace JapanTaxLaw.TransContcad2f550f6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcad2f550f6
