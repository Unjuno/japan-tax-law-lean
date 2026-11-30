import JapanTaxLaw.TransCont8c57ed2faaSpec

namespace JapanTaxLaw.TransCont8c57ed2faa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8c57ed2faa
