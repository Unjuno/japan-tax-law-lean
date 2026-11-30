import JapanTaxLaw.TransConte1e163091aSpec

namespace JapanTaxLaw.TransConte1e163091a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte1e163091a
