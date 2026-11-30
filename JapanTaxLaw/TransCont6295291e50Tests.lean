import JapanTaxLaw.TransCont6295291e50Spec

namespace JapanTaxLaw.TransCont6295291e50

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6295291e50
