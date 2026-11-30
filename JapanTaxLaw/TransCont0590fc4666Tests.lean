import JapanTaxLaw.TransCont0590fc4666Spec

namespace JapanTaxLaw.TransCont0590fc4666

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0590fc4666
