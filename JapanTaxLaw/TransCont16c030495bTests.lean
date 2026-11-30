import JapanTaxLaw.TransCont16c030495bSpec

namespace JapanTaxLaw.TransCont16c030495b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont16c030495b
