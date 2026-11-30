import JapanTaxLaw.TransContee1f9414bdSpec

namespace JapanTaxLaw.TransContee1f9414bd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContee1f9414bd
