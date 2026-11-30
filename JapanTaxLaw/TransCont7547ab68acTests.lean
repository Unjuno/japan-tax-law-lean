import JapanTaxLaw.TransCont7547ab68acSpec

namespace JapanTaxLaw.TransCont7547ab68ac

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7547ab68ac
