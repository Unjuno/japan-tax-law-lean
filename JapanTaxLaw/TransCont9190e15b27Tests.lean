import JapanTaxLaw.TransCont9190e15b27Spec

namespace JapanTaxLaw.TransCont9190e15b27

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9190e15b27
