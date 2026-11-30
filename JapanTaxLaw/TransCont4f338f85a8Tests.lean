import JapanTaxLaw.TransCont4f338f85a8Spec

namespace JapanTaxLaw.TransCont4f338f85a8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4f338f85a8
