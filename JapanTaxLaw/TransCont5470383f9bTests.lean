import JapanTaxLaw.TransCont5470383f9bSpec

namespace JapanTaxLaw.TransCont5470383f9b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5470383f9b
