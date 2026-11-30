import JapanTaxLaw.TransCont86d3ecaa9dSpec

namespace JapanTaxLaw.TransCont86d3ecaa9d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont86d3ecaa9d
