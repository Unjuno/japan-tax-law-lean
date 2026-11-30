import JapanTaxLaw.ApplyFwd116d197d92Spec

namespace JapanTaxLaw.ApplyFwd116d197d92

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd116d197d92
