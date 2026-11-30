import JapanTaxLaw.TransCont65ac2d3c87Spec

namespace JapanTaxLaw.TransCont65ac2d3c87

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont65ac2d3c87
