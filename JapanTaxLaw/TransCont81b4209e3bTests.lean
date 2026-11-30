import JapanTaxLaw.TransCont81b4209e3bSpec

namespace JapanTaxLaw.TransCont81b4209e3b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81b4209e3b
