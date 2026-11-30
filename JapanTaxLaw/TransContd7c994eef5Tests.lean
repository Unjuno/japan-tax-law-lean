import JapanTaxLaw.TransContd7c994eef5Spec

namespace JapanTaxLaw.TransContd7c994eef5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd7c994eef5
