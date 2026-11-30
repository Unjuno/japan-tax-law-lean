import JapanTaxLaw.ApplyFwd616597d5e1Spec

namespace JapanTaxLaw.ApplyFwd616597d5e1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd616597d5e1
