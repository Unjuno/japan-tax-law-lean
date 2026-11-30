import JapanTaxLaw.TransCont27c324fefeSpec

namespace JapanTaxLaw.TransCont27c324fefe

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont27c324fefe
