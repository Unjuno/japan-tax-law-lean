import JapanTaxLaw.TransCont46dba73a71Spec

namespace JapanTaxLaw.TransCont46dba73a71

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont46dba73a71
