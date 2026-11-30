import JapanTaxLaw.ApplyFwd77ecf3a5b4Spec

namespace JapanTaxLaw.ApplyFwd77ecf3a5b4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd77ecf3a5b4
