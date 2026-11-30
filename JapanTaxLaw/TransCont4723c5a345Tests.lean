import JapanTaxLaw.TransCont4723c5a345Spec

namespace JapanTaxLaw.TransCont4723c5a345

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4723c5a345
