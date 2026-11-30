import JapanTaxLaw.TransContea4f6f4830Spec

namespace JapanTaxLaw.TransContea4f6f4830

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContea4f6f4830
