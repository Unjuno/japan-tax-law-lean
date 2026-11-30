import JapanTaxLaw.ApplyFwdfea4110c78Spec

namespace JapanTaxLaw.ApplyFwdfea4110c78

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfea4110c78
