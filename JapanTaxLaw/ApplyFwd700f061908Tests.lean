import JapanTaxLaw.ApplyFwd700f061908Spec

namespace JapanTaxLaw.ApplyFwd700f061908

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd700f061908
