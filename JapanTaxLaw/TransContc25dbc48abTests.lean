import JapanTaxLaw.TransContc25dbc48abSpec

namespace JapanTaxLaw.TransContc25dbc48ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc25dbc48ab
