import JapanTaxLaw.TransCont56f61d7fbaSpec

namespace JapanTaxLaw.TransCont56f61d7fba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont56f61d7fba
