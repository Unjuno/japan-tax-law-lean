import JapanTaxLaw.TransConteb5bc5ec67Spec

namespace JapanTaxLaw.TransConteb5bc5ec67

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb5bc5ec67
