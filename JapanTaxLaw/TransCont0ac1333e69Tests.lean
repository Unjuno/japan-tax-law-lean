import JapanTaxLaw.TransCont0ac1333e69Spec

namespace JapanTaxLaw.TransCont0ac1333e69

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0ac1333e69
