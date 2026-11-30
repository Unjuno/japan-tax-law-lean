import JapanTaxLaw.TransContbb4ed62a67Spec

namespace JapanTaxLaw.TransContbb4ed62a67

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbb4ed62a67
