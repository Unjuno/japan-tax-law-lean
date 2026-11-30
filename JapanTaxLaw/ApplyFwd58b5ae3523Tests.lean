import JapanTaxLaw.ApplyFwd58b5ae3523Spec

namespace JapanTaxLaw.ApplyFwd58b5ae3523

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd58b5ae3523
