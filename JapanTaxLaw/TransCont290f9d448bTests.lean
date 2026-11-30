import JapanTaxLaw.TransCont290f9d448bSpec

namespace JapanTaxLaw.TransCont290f9d448b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont290f9d448b
