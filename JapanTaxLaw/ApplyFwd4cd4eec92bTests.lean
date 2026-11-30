import JapanTaxLaw.ApplyFwd4cd4eec92bSpec

namespace JapanTaxLaw.ApplyFwd4cd4eec92b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4cd4eec92b
