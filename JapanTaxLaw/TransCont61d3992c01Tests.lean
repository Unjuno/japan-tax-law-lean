import JapanTaxLaw.TransCont61d3992c01Spec

namespace JapanTaxLaw.TransCont61d3992c01

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61d3992c01
