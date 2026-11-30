import JapanTaxLaw.TransCont330376a223Spec

namespace JapanTaxLaw.TransCont330376a223

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont330376a223
