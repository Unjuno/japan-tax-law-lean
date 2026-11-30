import JapanTaxLaw.TransCont8c81b389a6Spec

namespace JapanTaxLaw.TransCont8c81b389a6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8c81b389a6
