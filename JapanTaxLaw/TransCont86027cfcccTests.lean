import JapanTaxLaw.TransCont86027cfcccSpec

namespace JapanTaxLaw.TransCont86027cfccc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont86027cfccc
