import JapanTaxLaw.TransCont738974652dSpec

namespace JapanTaxLaw.TransCont738974652d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont738974652d
