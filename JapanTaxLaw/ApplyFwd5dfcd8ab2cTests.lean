import JapanTaxLaw.ApplyFwd5dfcd8ab2cSpec

namespace JapanTaxLaw.ApplyFwd5dfcd8ab2c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5dfcd8ab2c
