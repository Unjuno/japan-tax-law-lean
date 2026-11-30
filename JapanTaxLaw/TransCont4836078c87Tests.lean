import JapanTaxLaw.TransCont4836078c87Spec

namespace JapanTaxLaw.TransCont4836078c87

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4836078c87
