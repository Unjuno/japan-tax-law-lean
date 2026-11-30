import JapanTaxLaw.TransCont18908b754dSpec

namespace JapanTaxLaw.TransCont18908b754d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont18908b754d
