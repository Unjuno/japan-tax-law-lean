import JapanTaxLaw.ApplyFwd00fe6e75abSpec

namespace JapanTaxLaw.ApplyFwd00fe6e75ab

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd00fe6e75ab
