import JapanTaxLaw.TransCont77d6b2007fSpec

namespace JapanTaxLaw.TransCont77d6b2007f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont77d6b2007f
