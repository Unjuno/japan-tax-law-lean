import JapanTaxLaw.TransCont7e15513a78Spec

namespace JapanTaxLaw.TransCont7e15513a78

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7e15513a78
