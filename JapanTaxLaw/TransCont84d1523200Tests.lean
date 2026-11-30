import JapanTaxLaw.TransCont84d1523200Spec

namespace JapanTaxLaw.TransCont84d1523200

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84d1523200
