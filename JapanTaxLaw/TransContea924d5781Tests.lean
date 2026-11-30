import JapanTaxLaw.TransContea924d5781Spec

namespace JapanTaxLaw.TransContea924d5781

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContea924d5781
