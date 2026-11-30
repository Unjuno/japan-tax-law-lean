import JapanTaxLaw.TransCont7d99eb7c8aSpec

namespace JapanTaxLaw.TransCont7d99eb7c8a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7d99eb7c8a
