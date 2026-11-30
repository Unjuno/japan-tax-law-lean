import JapanTaxLaw.TransContbd1a925d58Spec

namespace JapanTaxLaw.TransContbd1a925d58

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbd1a925d58
