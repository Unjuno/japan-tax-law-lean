import JapanTaxLaw.TransCont9a00684bb9Spec

namespace JapanTaxLaw.TransCont9a00684bb9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9a00684bb9
