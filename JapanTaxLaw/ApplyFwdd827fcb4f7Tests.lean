import JapanTaxLaw.ApplyFwdd827fcb4f7Spec

namespace JapanTaxLaw.ApplyFwdd827fcb4f7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd827fcb4f7
