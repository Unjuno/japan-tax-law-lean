import JapanTaxLaw.TransCont66938db061Spec

namespace JapanTaxLaw.TransCont66938db061

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont66938db061
