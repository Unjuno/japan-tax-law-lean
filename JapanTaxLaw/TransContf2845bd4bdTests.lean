import JapanTaxLaw.TransContf2845bd4bdSpec

namespace JapanTaxLaw.TransContf2845bd4bd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf2845bd4bd
