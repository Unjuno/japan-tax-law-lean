import JapanTaxLaw.TransCont3a393b93ecSpec

namespace JapanTaxLaw.TransCont3a393b93ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3a393b93ec
