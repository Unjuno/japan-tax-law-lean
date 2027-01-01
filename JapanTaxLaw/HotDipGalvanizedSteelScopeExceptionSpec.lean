/-
# Independent specification for the source gate in 508CO0000000254 Article 1(1)(1)(ロ).

Exact normative unit:
`NORM|1be7d7e200882d1e5b33e396e9177c98d086cf3a5552f4abcb2515d32670cda5`.
The source fixes an inclusive ratio threshold for at least one of boron,
manganese and titanium, requires the other elements to remain below their
respective thresholds, and excludes the listed sibling categories.

The threshold fractions and the underlying legal classifications remain
caller-established. This is an independent Boolean specification of that
computable slice, not a determination that an item legally qualifies.
-/

namespace JapanTaxLaw.HotDipGalvanizedSteelScopeException

def specAtLeast (mass total thresholdNumerator thresholdDenominator : Nat) : Bool :=
  decide (total > 0 && thresholdDenominator > 0 &&
    mass * thresholdDenominator >= total * thresholdNumerator)

def specBranch
    (isHeadingA isHeadingB isHotDip isOtherAlloySteel : Bool)
    (boron manganese titanium total : Nat)
    (boronNumerator boronDenominator manganeseNumerator manganeseDenominator
      titaniumNumerator titaniumDenominator : Nat)
    (otherElementsBelow listedException : Bool) : Bool :=
  decide ((isHeadingA || isHeadingB) && isHotDip && isOtherAlloySteel &&
    (specAtLeast boron total boronNumerator boronDenominator ||
     specAtLeast manganese total manganeseNumerator manganeseDenominator ||
     specAtLeast titanium total titaniumNumerator titaniumDenominator) &&
    otherElementsBelow && !listedException)

end JapanTaxLaw.HotDipGalvanizedSteelScopeException
