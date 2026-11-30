import JapanTaxLaw.TransContd61813b559Spec

namespace JapanTaxLaw.TransContd61813b559

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd61813b559
