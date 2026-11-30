import JapanTaxLaw.TransCont4d764c8787Spec

namespace JapanTaxLaw.TransCont4d764c8787

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4d764c8787
