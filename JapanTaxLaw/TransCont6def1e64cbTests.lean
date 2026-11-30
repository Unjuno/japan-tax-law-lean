import JapanTaxLaw.TransCont6def1e64cbSpec

namespace JapanTaxLaw.TransCont6def1e64cb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6def1e64cb
