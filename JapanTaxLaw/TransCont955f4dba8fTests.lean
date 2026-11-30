import JapanTaxLaw.TransCont955f4dba8fSpec

namespace JapanTaxLaw.TransCont955f4dba8f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont955f4dba8f
