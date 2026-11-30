import JapanTaxLaw.ApplyFwdb7e5200976Spec

namespace JapanTaxLaw.ApplyFwdb7e5200976

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb7e5200976
