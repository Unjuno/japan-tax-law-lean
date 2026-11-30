import JapanTaxLaw.TransCont8ad2c2bb25Spec

namespace JapanTaxLaw.TransCont8ad2c2bb25

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ad2c2bb25
