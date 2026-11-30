import JapanTaxLaw.TransCont53f3847bbcSpec

namespace JapanTaxLaw.TransCont53f3847bbc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont53f3847bbc
