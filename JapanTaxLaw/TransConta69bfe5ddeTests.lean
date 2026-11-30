import JapanTaxLaw.TransConta69bfe5ddeSpec

namespace JapanTaxLaw.TransConta69bfe5dde

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta69bfe5dde
