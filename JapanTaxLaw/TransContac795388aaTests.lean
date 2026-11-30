import JapanTaxLaw.TransContac795388aaSpec

namespace JapanTaxLaw.TransContac795388aa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContac795388aa
