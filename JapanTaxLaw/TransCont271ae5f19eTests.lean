import JapanTaxLaw.TransCont271ae5f19eSpec

namespace JapanTaxLaw.TransCont271ae5f19e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont271ae5f19e
