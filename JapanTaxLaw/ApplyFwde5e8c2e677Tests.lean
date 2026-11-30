import JapanTaxLaw.ApplyFwde5e8c2e677Spec

namespace JapanTaxLaw.ApplyFwde5e8c2e677

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde5e8c2e677
