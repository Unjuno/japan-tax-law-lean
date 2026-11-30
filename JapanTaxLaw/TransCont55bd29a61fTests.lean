import JapanTaxLaw.TransCont55bd29a61fSpec

namespace JapanTaxLaw.TransCont55bd29a61f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont55bd29a61f
