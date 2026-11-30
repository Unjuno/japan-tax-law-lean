import JapanTaxLaw.ApplyFwde1fdbf52cbSpec

namespace JapanTaxLaw.ApplyFwde1fdbf52cb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde1fdbf52cb
