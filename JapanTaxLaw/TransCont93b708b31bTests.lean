import JapanTaxLaw.TransCont93b708b31bSpec

namespace JapanTaxLaw.TransCont93b708b31b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont93b708b31b
