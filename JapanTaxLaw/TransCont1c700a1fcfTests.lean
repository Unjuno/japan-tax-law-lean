import JapanTaxLaw.TransCont1c700a1fcfSpec

namespace JapanTaxLaw.TransCont1c700a1fcf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1c700a1fcf
