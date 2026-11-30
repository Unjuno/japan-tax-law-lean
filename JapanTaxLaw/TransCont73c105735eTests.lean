import JapanTaxLaw.TransCont73c105735eSpec

namespace JapanTaxLaw.TransCont73c105735e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont73c105735e
