import JapanTaxLaw.ApplyFwdc2c14995f7Spec

namespace JapanTaxLaw.ApplyFwdc2c14995f7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc2c14995f7
