import JapanTaxLaw.TransContbb16ad26eaSpec

namespace JapanTaxLaw.TransContbb16ad26ea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbb16ad26ea
