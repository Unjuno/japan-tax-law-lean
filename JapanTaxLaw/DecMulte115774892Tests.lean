import JapanTaxLaw.DecMulte115774892Spec

namespace JapanTaxLaw.DecMulte115774892

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMulte115774892
