import JapanTaxLaw.TransConta0bb55c1deSpec

namespace JapanTaxLaw.TransConta0bb55c1de

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta0bb55c1de
