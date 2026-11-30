import JapanTaxLaw.ApplyFwd61fadf05adSpec

namespace JapanTaxLaw.ApplyFwd61fadf05ad

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd61fadf05ad
