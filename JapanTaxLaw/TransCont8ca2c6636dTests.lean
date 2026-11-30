import JapanTaxLaw.TransCont8ca2c6636dSpec

namespace JapanTaxLaw.TransCont8ca2c6636d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ca2c6636d
