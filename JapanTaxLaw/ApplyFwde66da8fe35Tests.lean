import JapanTaxLaw.ApplyFwde66da8fe35Spec

namespace JapanTaxLaw.ApplyFwde66da8fe35

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde66da8fe35
