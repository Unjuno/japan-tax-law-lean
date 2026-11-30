import JapanTaxLaw.TransCont9f9f78e54aSpec

namespace JapanTaxLaw.TransCont9f9f78e54a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9f9f78e54a
