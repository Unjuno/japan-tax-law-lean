import JapanTaxLaw.ApplyFwd30276bbfdcSpec

namespace JapanTaxLaw.ApplyFwd30276bbfdc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd30276bbfdc
