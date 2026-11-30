import JapanTaxLaw.ApplyFwde42cee4ccaSpec

namespace JapanTaxLaw.ApplyFwde42cee4cca

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde42cee4cca
