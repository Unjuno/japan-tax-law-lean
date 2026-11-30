import JapanTaxLaw.TransCont5d9cb65afcSpec

namespace JapanTaxLaw.TransCont5d9cb65afc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5d9cb65afc
