import JapanTaxLaw.TransCont388c0151a5Spec

namespace JapanTaxLaw.TransCont388c0151a5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont388c0151a5
