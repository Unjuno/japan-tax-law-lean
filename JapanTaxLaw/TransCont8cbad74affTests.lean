import JapanTaxLaw.TransCont8cbad74affSpec

namespace JapanTaxLaw.TransCont8cbad74aff

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8cbad74aff
