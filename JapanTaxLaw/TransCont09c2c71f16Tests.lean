import JapanTaxLaw.TransCont09c2c71f16Spec

namespace JapanTaxLaw.TransCont09c2c71f16

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont09c2c71f16
