import JapanTaxLaw.TransContd4534835d3Spec

namespace JapanTaxLaw.TransContd4534835d3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd4534835d3
