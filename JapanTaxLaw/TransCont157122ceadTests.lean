import JapanTaxLaw.TransCont157122ceadSpec

namespace JapanTaxLaw.TransCont157122cead

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont157122cead
