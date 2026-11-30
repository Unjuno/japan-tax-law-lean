import JapanTaxLaw.TransCont57c4abddd1Spec

namespace JapanTaxLaw.TransCont57c4abddd1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont57c4abddd1
