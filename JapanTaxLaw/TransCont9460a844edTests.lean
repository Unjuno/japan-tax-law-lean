import JapanTaxLaw.TransCont9460a844edSpec

namespace JapanTaxLaw.TransCont9460a844ed

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9460a844ed
