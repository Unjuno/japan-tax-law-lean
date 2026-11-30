import JapanTaxLaw.TransConta604a739a5Spec

namespace JapanTaxLaw.TransConta604a739a5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta604a739a5
