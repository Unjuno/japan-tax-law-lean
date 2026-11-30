import JapanTaxLaw.TransContdfb62ea838Spec

namespace JapanTaxLaw.TransContdfb62ea838

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdfb62ea838
