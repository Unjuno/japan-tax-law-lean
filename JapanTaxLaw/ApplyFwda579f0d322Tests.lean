import JapanTaxLaw.ApplyFwda579f0d322Spec

namespace JapanTaxLaw.ApplyFwda579f0d322

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda579f0d322
