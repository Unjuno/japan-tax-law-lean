import JapanTaxLaw.TransCont4e5189b691Spec

namespace JapanTaxLaw.TransCont4e5189b691

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4e5189b691
