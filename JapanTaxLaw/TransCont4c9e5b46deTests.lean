import JapanTaxLaw.TransCont4c9e5b46deSpec

namespace JapanTaxLaw.TransCont4c9e5b46de

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4c9e5b46de
