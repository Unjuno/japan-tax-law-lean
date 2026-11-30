import JapanTaxLaw.TransCont4612c5d6abSpec

namespace JapanTaxLaw.TransCont4612c5d6ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4612c5d6ab
