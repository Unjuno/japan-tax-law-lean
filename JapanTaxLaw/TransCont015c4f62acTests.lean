import JapanTaxLaw.TransCont015c4f62acSpec

namespace JapanTaxLaw.TransCont015c4f62ac

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont015c4f62ac
