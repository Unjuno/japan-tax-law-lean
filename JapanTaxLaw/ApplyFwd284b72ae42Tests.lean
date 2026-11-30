import JapanTaxLaw.ApplyFwd284b72ae42Spec

namespace JapanTaxLaw.ApplyFwd284b72ae42

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd284b72ae42
