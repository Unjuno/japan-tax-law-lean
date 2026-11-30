import JapanTaxLaw.TransCont15809feb8dSpec

namespace JapanTaxLaw.TransCont15809feb8d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont15809feb8d
