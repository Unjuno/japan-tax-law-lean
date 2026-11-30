import JapanTaxLaw.TransCont6bb761a81bSpec

namespace JapanTaxLaw.TransCont6bb761a81b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6bb761a81b
