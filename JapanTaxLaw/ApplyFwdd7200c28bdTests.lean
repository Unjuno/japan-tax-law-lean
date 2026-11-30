import JapanTaxLaw.ApplyFwdd7200c28bdSpec

namespace JapanTaxLaw.ApplyFwdd7200c28bd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd7200c28bd
