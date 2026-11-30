import JapanTaxLaw.TransCont7a85f8518dSpec

namespace JapanTaxLaw.TransCont7a85f8518d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7a85f8518d
