import JapanTaxLaw.ApplyFwda43f10ac0dSpec

namespace JapanTaxLaw.ApplyFwda43f10ac0d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda43f10ac0d
