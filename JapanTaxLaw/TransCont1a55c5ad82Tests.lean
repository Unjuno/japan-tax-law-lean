import JapanTaxLaw.TransCont1a55c5ad82Spec

namespace JapanTaxLaw.TransCont1a55c5ad82

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1a55c5ad82
