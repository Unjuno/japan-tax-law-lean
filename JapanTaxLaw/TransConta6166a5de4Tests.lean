import JapanTaxLaw.TransConta6166a5de4Spec

namespace JapanTaxLaw.TransConta6166a5de4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta6166a5de4
