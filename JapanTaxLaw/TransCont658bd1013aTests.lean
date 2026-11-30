import JapanTaxLaw.TransCont658bd1013aSpec

namespace JapanTaxLaw.TransCont658bd1013a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont658bd1013a
