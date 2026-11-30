import JapanTaxLaw.TransCont97cf2a17d7Spec

namespace JapanTaxLaw.TransCont97cf2a17d7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont97cf2a17d7
