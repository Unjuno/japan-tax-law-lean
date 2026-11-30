import JapanTaxLaw.TransCont930e8ce881Spec

namespace JapanTaxLaw.TransCont930e8ce881

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont930e8ce881
