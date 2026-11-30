import JapanTaxLaw.ApplyFwdd69f62203bSpec

namespace JapanTaxLaw.ApplyFwdd69f62203b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd69f62203b
