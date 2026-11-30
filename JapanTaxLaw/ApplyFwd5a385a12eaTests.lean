import JapanTaxLaw.ApplyFwd5a385a12eaSpec

namespace JapanTaxLaw.ApplyFwd5a385a12ea

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5a385a12ea
