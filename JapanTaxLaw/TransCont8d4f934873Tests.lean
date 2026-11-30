import JapanTaxLaw.TransCont8d4f934873Spec

namespace JapanTaxLaw.TransCont8d4f934873

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8d4f934873
