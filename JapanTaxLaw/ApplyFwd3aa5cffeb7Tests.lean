import JapanTaxLaw.ApplyFwd3aa5cffeb7Spec

namespace JapanTaxLaw.ApplyFwd3aa5cffeb7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3aa5cffeb7
