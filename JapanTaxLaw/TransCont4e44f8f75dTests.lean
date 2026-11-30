import JapanTaxLaw.TransCont4e44f8f75dSpec

namespace JapanTaxLaw.TransCont4e44f8f75d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4e44f8f75d
