import JapanTaxLaw.TransCont285a8079b4Spec

namespace JapanTaxLaw.TransCont285a8079b4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont285a8079b4
