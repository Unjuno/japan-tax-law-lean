import JapanTaxLaw.TransCont40cb59c03aSpec

namespace JapanTaxLaw.TransCont40cb59c03a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont40cb59c03a
