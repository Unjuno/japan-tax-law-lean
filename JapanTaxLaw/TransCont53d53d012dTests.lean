import JapanTaxLaw.TransCont53d53d012dSpec

namespace JapanTaxLaw.TransCont53d53d012d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont53d53d012d
