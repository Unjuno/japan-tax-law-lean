import JapanTaxLaw.TransCont38474af706Spec

namespace JapanTaxLaw.TransCont38474af706

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont38474af706
