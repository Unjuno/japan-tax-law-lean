import JapanTaxLaw.TransCont1fd46a96abSpec

namespace JapanTaxLaw.TransCont1fd46a96ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1fd46a96ab
