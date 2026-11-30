import JapanTaxLaw.ApplyFwde3f725879bSpec

namespace JapanTaxLaw.ApplyFwde3f725879b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde3f725879b
