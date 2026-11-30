import JapanTaxLaw.TransCont97d3479e87Spec

namespace JapanTaxLaw.TransCont97d3479e87

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont97d3479e87
