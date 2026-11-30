import JapanTaxLaw.TransConta7babec323Spec

namespace JapanTaxLaw.TransConta7babec323

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta7babec323
