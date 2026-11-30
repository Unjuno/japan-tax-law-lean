import JapanTaxLaw.TransCont411ff3db06Spec

namespace JapanTaxLaw.TransCont411ff3db06

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont411ff3db06
