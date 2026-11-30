import JapanTaxLaw.TransCont4b4dc6403dSpec

namespace JapanTaxLaw.TransCont4b4dc6403d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4b4dc6403d
