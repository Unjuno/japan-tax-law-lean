import JapanTaxLaw.TransCont4667b2a4ecSpec

namespace JapanTaxLaw.TransCont4667b2a4ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4667b2a4ec
