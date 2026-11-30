import JapanTaxLaw.TransCont156c49cfa4Spec

namespace JapanTaxLaw.TransCont156c49cfa4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont156c49cfa4
