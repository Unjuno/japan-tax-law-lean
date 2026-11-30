import JapanTaxLaw.ApplyFwd252d68e84eSpec

namespace JapanTaxLaw.ApplyFwd252d68e84e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd252d68e84e
