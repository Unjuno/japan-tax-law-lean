import JapanTaxLaw.TransCont6595c66dc7Spec

namespace JapanTaxLaw.TransCont6595c66dc7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6595c66dc7
