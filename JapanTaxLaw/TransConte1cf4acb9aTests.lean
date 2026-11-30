import JapanTaxLaw.TransConte1cf4acb9aSpec

namespace JapanTaxLaw.TransConte1cf4acb9a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte1cf4acb9a
