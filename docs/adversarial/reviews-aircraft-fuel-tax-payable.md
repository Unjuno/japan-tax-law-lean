# Adversarial review — 航空機燃料税法 第十四条(1)第四号 / AircraftFuelTaxPayable

### AircraftFuelTaxPayable.lean

Norm unit: `NORM|31853737b54418463cfebedef7cb3e1b726b7dcc8b6a90af037e37aa1372c385`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. The payable amount is `first − second` rather than `second − first`.
2. A negative difference is represented by truncation to zero (saturating) rather than a signed debt.
3. The independent spec merely restates the implementation's conditional.

## T — reproduction tests
1. `payable 100 40 = 60`, `payable 100 140 = 0` (kernel-decided).
2. `specPayable = second - first` (Nat subtraction floors at zero); universal `agreePayable` bridges both branches.
3. Pin needle is verbatim in the pinned article 14 of law 347AC0000000007.

## D — decisions
1. REFUTED — 原文 says 第二号税額から前号税額を控除した金額; impl subtracts first from second.
2. REFUTED — `NaN`-free Nat domain with saturating floor; `payable 100 140 = 0` is kernel-decided.
3. REFUTED — spec uses direct Nat subtraction with no implementation identifier; `agreePayable` is a theorem.

## C — competing interpretations
- Whether an excess of the first item over the second creates a refund or carry-forward is a separate norm and is not modelled.

## U — uncertainty
- Determination of each item's tax amount, returns and procedures are caller-established. Human legal review pending (`LEGAL_REVIEW_PENDING`).
