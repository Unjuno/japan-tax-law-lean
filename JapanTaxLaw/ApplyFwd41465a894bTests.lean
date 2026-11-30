import JapanTaxLaw.ApplyFwd41465a894bSpec

namespace JapanTaxLaw.ApplyFwd41465a894b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd41465a894b
