import JapanTaxLaw.TransCont828a6ed594Spec

namespace JapanTaxLaw.TransCont828a6ed594

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont828a6ed594
