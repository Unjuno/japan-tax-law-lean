import JapanTaxLaw.TransCont8504c7ee43Spec

namespace JapanTaxLaw.TransCont8504c7ee43

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8504c7ee43
