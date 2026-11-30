import JapanTaxLaw.TransConta9bba23808Spec

namespace JapanTaxLaw.TransConta9bba23808

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta9bba23808
