import JapanTaxLaw.ApplyFwd49fad6c16dSpec

namespace JapanTaxLaw.ApplyFwd49fad6c16d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd49fad6c16d
