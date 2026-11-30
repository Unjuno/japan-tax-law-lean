import JapanTaxLaw.TransContfcc5faa0d0Spec

namespace JapanTaxLaw.TransContfcc5faa0d0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfcc5faa0d0
