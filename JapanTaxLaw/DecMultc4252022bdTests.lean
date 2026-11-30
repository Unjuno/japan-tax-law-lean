import JapanTaxLaw.DecMultc4252022bdSpec

namespace JapanTaxLaw.DecMultc4252022bd

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10000000 = 104475 := by decide
example : specApply 10000000 = applyMultiplier 10000000 := agree 10000000

end JapanTaxLaw.DecMultc4252022bd
