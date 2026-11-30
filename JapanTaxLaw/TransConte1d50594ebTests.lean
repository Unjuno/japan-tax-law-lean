import JapanTaxLaw.TransConte1d50594ebSpec

namespace JapanTaxLaw.TransConte1d50594eb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte1d50594eb
