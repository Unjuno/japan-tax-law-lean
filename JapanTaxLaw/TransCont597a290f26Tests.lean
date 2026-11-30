import JapanTaxLaw.TransCont597a290f26Spec

namespace JapanTaxLaw.TransCont597a290f26

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont597a290f26
