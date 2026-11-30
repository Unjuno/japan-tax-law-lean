import JapanTaxLaw.TransContb859d64709Spec

namespace JapanTaxLaw.TransContb859d64709

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb859d64709
