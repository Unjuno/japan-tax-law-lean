import JapanTaxLaw.TransConte32badbae4Spec

namespace JapanTaxLaw.TransConte32badbae4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte32badbae4
