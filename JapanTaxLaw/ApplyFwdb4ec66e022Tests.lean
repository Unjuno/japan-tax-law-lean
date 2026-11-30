import JapanTaxLaw.ApplyFwdb4ec66e022Spec

namespace JapanTaxLaw.ApplyFwdb4ec66e022

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb4ec66e022
