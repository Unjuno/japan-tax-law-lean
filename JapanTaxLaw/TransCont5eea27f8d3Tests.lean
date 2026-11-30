import JapanTaxLaw.TransCont5eea27f8d3Spec

namespace JapanTaxLaw.TransCont5eea27f8d3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5eea27f8d3
