import JapanTaxLaw.TransCont0d288c54eaSpec

namespace JapanTaxLaw.TransCont0d288c54ea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0d288c54ea
