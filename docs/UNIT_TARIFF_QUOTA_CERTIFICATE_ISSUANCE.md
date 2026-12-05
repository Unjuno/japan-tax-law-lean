# Tariff quota certificate issuance — exact unit scope

## Pinned source

- Law: 関税割当制度に関する政令 (`336CO0000000153`)
- Revision: `336CO0000000153_20260401_508CO0000000085` (`CurrentEnforced`)
- Snapshot SHA-256: `81BEF06A836F14B4E6F076BE5DE85026B4131C88FD2277EEA91E310676EDF27E`
- Provision: art. 2(3), `Paragraph#3/ParagraphSentence/Sentence#1`
- Normative unit: `NORM|282152f0b92546257eaa9ae7e6c83335308f69bf136379bca3c5f85d9c330388`

Verbatim source: 「前項の割当ては、割当数量を記載した関税割当証明書（以下「証明書」という。）を発給して行うものとする。」

## Model

`allocationProcedureComplies` states that, when an allocation is made under
the preceding paragraph, a certificate is issued and records the allocated
quantity. It does not compute eligibility or the quota amount. The candidate
allocation, issuance fact, and recorded quantity are caller inputs.

The implementation and independent specification agree for all Boolean input
combinations by Lean kernel proof. Boundary examples check no allocation,
missing certificate, missing recorded quantity, and the fully satisfied case.
The dedicated source audit binds the exact paragraph to its current enforced
revision and pinned digest.

## Limits

Eligibility, allocation amounts, certificate validity, application
requirements, all other paragraphs, and cross-law interpretation are outside
this model. Human legal review remains `LEGAL_REVIEW_PENDING`. The work does
not claim that the unit or broader project is legally complete.
