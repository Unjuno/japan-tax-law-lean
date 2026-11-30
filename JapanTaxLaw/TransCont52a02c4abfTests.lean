import JapanTaxLaw.TransCont52a02c4abfSpec

namespace JapanTaxLaw.TransCont52a02c4abf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont52a02c4abf
