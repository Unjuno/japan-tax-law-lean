# Petroleum gas Article 12(3)(1) refund amount — review checkpoint

Status: source and arithmetic slice prepared; **independent adversarial review and LEGAL_REVIEW_PENDING**.

## Source pin

- Law: `341CO0000000005` (石油ガス税法施行令), current revision `341CO0000000005_20250401_507CO0000000006`.
- Normative unit: `NORM|348aa5c1361226e3326d16cf2dba0b57889ed9e7195ff507130ac27e3d7ae659`.
- Source path: `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#1/ItemSentence/Column#2/Sentence#1`.
- Raw snapshot SHA-256: `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`.

## Scope challenge

- H: the rule calculates tax at the shipment-date rate on eligible uncollected taxable-gas weight, then excludes tax amounts credited or refunded under another law.
- T: the source audit fixes the current revision, raw hash, exact unit text and source path; kernel tests cover partial and full reductions and the independent bridge.
- D: weight, rate and credited tax are caller-established inputs. `credit ≤ gross` is a required proof because the text calls the excluded credit a portion of the gross amount.
- C: a later rate, exempt weight or a credit larger than the gross amount changes or invalidates the calculation; rate choice and eligibility stay outside the model, and over-credit is outside its input domain.
- U: rate history, weight measurement, the other-law credit/refund calculation, approval procedure, rounding and legal correctness are unresolved.

This checkpoint is not an independent adversarial review or legal determination.
