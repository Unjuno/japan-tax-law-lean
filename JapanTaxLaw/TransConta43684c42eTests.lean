import JapanTaxLaw.TransConta43684c42eSpec

namespace JapanTaxLaw.TransConta43684c42e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta43684c42e
