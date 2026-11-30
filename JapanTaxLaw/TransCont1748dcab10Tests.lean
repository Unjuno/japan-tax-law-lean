import JapanTaxLaw.TransCont1748dcab10Spec

namespace JapanTaxLaw.TransCont1748dcab10

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1748dcab10
