import JapanTaxLaw.TransCont8a6f274bfcSpec

namespace JapanTaxLaw.TransCont8a6f274bfc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8a6f274bfc
