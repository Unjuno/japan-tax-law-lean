import JapanTaxLaw.TransCont9c7e233eaeSpec

namespace JapanTaxLaw.TransCont9c7e233eae

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9c7e233eae
