import JapanTaxLaw.ApplyFwdc1d8fa4533Spec

namespace JapanTaxLaw.ApplyFwdc1d8fa4533

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc1d8fa4533
