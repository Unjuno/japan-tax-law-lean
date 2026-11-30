import JapanTaxLaw.TransContbb99240afcSpec

namespace JapanTaxLaw.TransContbb99240afc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbb99240afc
