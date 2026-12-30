# Mechanical adversarial review — 関税定率法9条8項1号の追加関税上限

- Normative unit: `NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a`
- Source: 関税定率法 art. 9(8)(一), revision `143AC0000000054_20260601_508AC0000000005`.
- Scope: the signed arithmetic ceiling on the additional duty in this exact item.

- **H**: The sentence allows an additional duty on specified imports, capped by taxable value minus the appropriate domestic wholesale price and minus the table-rate duty.
- **T**: The formalized predicate is `additionalDuty ≤ taxableValue − domesticWholesale − tableDuty`. The cap is signed; a negative residual is not silently replaced with zero.
- **D**: Shipment designation, dates, quantity/value trigger, comparator selection, wholesale-price estimate, adjustments for similar goods, and table-rate duty are caller-established inputs.
- **C**: The independent specification states the equivalent summed-price inequality. Tests cover a positive residual, exact cap, cap+1, zero residual, and negative residual.
- **U**: The abstraction does not decide statutory eligibility, impose duty, or resolve valuation. No independent human challenge or legal review has occurred; `LEGAL_REVIEW_PENDING`.

Automated review is not legal approval. No person or approval date is asserted.
