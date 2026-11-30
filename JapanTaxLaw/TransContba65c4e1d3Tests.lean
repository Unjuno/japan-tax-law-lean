import JapanTaxLaw.TransContba65c4e1d3Spec

namespace JapanTaxLaw.TransContba65c4e1d3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContba65c4e1d3
