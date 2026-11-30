import JapanTaxLaw.ApplyFwddd11a351cdSpec

namespace JapanTaxLaw.ApplyFwddd11a351cd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddd11a351cd
