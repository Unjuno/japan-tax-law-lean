import JapanTaxLaw.TransCont17688786dfSpec

namespace JapanTaxLaw.TransCont17688786df

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont17688786df
