import JapanTaxLaw.TransCont4ba9268a54Spec

namespace JapanTaxLaw.TransCont4ba9268a54

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4ba9268a54
