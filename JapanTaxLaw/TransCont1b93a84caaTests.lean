import JapanTaxLaw.TransCont1b93a84caaSpec

namespace JapanTaxLaw.TransCont1b93a84caa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1b93a84caa
