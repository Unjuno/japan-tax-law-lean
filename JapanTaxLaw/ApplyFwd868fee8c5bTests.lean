import JapanTaxLaw.ApplyFwd868fee8c5bSpec

namespace JapanTaxLaw.ApplyFwd868fee8c5b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd868fee8c5b
