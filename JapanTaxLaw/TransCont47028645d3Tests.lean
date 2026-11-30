import JapanTaxLaw.TransCont47028645d3Spec

namespace JapanTaxLaw.TransCont47028645d3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont47028645d3
