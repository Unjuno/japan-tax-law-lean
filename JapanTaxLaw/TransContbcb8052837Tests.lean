import JapanTaxLaw.TransContbcb8052837Spec

namespace JapanTaxLaw.TransContbcb8052837

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcb8052837
