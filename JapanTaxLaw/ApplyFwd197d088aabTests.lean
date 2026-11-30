import JapanTaxLaw.ApplyFwd197d088aabSpec

namespace JapanTaxLaw.ApplyFwd197d088aab

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd197d088aab
