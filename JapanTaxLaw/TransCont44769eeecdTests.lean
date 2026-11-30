import JapanTaxLaw.TransCont44769eeecdSpec

namespace JapanTaxLaw.TransCont44769eeecd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont44769eeecd
