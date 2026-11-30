import JapanTaxLaw.TransCont8fac5f55d9Spec

namespace JapanTaxLaw.TransCont8fac5f55d9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8fac5f55d9
