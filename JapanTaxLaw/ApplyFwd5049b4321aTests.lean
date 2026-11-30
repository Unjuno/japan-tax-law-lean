import JapanTaxLaw.ApplyFwd5049b4321aSpec

namespace JapanTaxLaw.ApplyFwd5049b4321a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5049b4321a
