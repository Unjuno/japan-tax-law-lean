import JapanTaxLaw.ApplyFwd00f16c20cdSpec

namespace JapanTaxLaw.ApplyFwd00f16c20cd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd00f16c20cd
