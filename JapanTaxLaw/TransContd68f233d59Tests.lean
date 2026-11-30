import JapanTaxLaw.TransContd68f233d59Spec

namespace JapanTaxLaw.TransContd68f233d59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd68f233d59
