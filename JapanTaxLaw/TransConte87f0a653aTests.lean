import JapanTaxLaw.TransConte87f0a653aSpec

namespace JapanTaxLaw.TransConte87f0a653a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte87f0a653a
