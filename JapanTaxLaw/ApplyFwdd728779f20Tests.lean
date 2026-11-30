import JapanTaxLaw.ApplyFwdd728779f20Spec

namespace JapanTaxLaw.ApplyFwdd728779f20

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd728779f20
