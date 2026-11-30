import JapanTaxLaw.ApplyFwd8ef17f5ebfSpec

namespace JapanTaxLaw.ApplyFwd8ef17f5ebf

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8ef17f5ebf
