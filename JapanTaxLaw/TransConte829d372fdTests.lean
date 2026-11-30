import JapanTaxLaw.TransConte829d372fdSpec

namespace JapanTaxLaw.TransConte829d372fd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte829d372fd
