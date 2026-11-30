import JapanTaxLaw.TransConta35203d658Spec

namespace JapanTaxLaw.TransConta35203d658

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta35203d658
