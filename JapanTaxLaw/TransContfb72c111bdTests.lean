import JapanTaxLaw.TransContfb72c111bdSpec

namespace JapanTaxLaw.TransContfb72c111bd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfb72c111bd
