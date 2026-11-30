import JapanTaxLaw.TransCont8df4f81016Spec

namespace JapanTaxLaw.TransCont8df4f81016

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8df4f81016
