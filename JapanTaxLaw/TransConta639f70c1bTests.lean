import JapanTaxLaw.TransConta639f70c1bSpec

namespace JapanTaxLaw.TransConta639f70c1b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta639f70c1b
