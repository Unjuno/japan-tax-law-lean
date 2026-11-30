import JapanTaxLaw.TransCont4ed3cf113eSpec

namespace JapanTaxLaw.TransCont4ed3cf113e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4ed3cf113e
