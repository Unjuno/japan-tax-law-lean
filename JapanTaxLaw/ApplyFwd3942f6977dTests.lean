import JapanTaxLaw.ApplyFwd3942f6977dSpec

namespace JapanTaxLaw.ApplyFwd3942f6977d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3942f6977d
