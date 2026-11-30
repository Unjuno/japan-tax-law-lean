import JapanTaxLaw.TransCont9a79ea094aSpec

namespace JapanTaxLaw.TransCont9a79ea094a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9a79ea094a
