import JapanTaxLaw.TransCont54518b1722Spec

namespace JapanTaxLaw.TransCont54518b1722

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54518b1722
