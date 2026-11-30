import JapanTaxLaw.TransContd36c5080dfSpec

namespace JapanTaxLaw.TransContd36c5080df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd36c5080df
