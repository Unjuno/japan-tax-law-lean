import JapanTaxLaw.ApplyFwdeced2d9c07Spec

namespace JapanTaxLaw.ApplyFwdeced2d9c07

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdeced2d9c07
