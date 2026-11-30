import JapanTaxLaw.TransCont73621190c4Spec

namespace JapanTaxLaw.TransCont73621190c4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont73621190c4
