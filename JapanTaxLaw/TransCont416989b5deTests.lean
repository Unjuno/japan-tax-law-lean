import JapanTaxLaw.TransCont416989b5deSpec

namespace JapanTaxLaw.TransCont416989b5de

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont416989b5de
