import JapanTaxLaw.TransCont9833839b8eSpec

namespace JapanTaxLaw.TransCont9833839b8e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9833839b8e
