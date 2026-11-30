import JapanTaxLaw.TransCont5daa1a407fSpec

namespace JapanTaxLaw.TransCont5daa1a407f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5daa1a407f
