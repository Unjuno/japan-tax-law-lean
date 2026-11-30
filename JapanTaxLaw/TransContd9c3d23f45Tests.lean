import JapanTaxLaw.TransContd9c3d23f45Spec

namespace JapanTaxLaw.TransContd9c3d23f45

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd9c3d23f45
