import JapanTaxLaw.ApplyFwdcebee34147Spec

namespace JapanTaxLaw.ApplyFwdcebee34147

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdcebee34147
