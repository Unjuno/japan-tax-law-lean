import JapanTaxLaw.TransCont17c26c3b93Spec

namespace JapanTaxLaw.TransCont17c26c3b93

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont17c26c3b93
