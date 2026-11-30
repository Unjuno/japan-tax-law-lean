import JapanTaxLaw.ApplyFwd1de1370d3fSpec

namespace JapanTaxLaw.ApplyFwd1de1370d3f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1de1370d3f
