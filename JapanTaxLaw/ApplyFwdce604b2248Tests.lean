import JapanTaxLaw.ApplyFwdce604b2248Spec

namespace JapanTaxLaw.ApplyFwdce604b2248

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdce604b2248
