# Unit review — 国税通則法施行令 art.39の2(2)

- normative_id: `NORM|230674f6f0a508eb34dfe01e6c65eba91541cc08dc583b35ff18351be914b60a`
- Law/revision: `337CO0000000135` / `337CO0000000135_20260401_507CO0000000126` (effective 2026-04-01)
- Source: `data/raw/337CO0000000135_20260401_507CO0000000126.law.json`
- Source path: `LawBody[3]/MainProvision/MainProvision[9]/Article:39_2/Article#39_2/Paragraph#2/ParagraphSentence/Sentence#1`
- Raw snapshot SHA-256: `d43732150ecbf2b0e12426c5a3b0289921be919480ddda742a9650cbd13986af`

## Bounded model

Article 39の2(2) directs that the direct and indirect holding ratios be added to decide whether the 50% condition in paragraph 1 item 1 is met. The implementation uses exact integer numerator/positive-denominator pairs and an inclusive threshold via cross multiplication. The direct ratio helper expresses held shares or contribution amount divided by issued shares or contributions, with positive issued total as a caller precondition.

The indirect ratio is supplied as a caller-established rational. Its derivation is defined in paragraph 3 and is outside this unit. Ownership-chain attribution, the wider special-relationship rules, the underlying facts, and legal review remain outside the model. Human legal review is `LEGAL_REVIEW_PENDING`.

The independent specification reverses the addends and proves agreement. Kernel examples cover an exact direct ratio, 49%, 50%, 51%, indirect-only threshold, and direct-only threshold. These establish the arithmetic slice only; they do not establish the legally correct indirect ratio or related-party status.

## H/T/D/C/U self-check (not an independent review)

- **H** — For caller-established direct and indirect ratios, the combined ratio is their exact sum; the paragraph 1 item 1 threshold is met at or above one half.
- **T** — The raw snapshot is pinned by revision, exact source path, and SHA-256. The formal model uses positive denominators and cross multiplication, avoiding decimal approximation.
- **D** — PASS for the stated arithmetic model: Lean kernel proofs establish threshold equivalence and implementation/spec agreement; examples check below, at, and above 50%.
- **C** — Paragraph 3 defines how indirect ratios are derived and when multiple qualifying corporations' ratios are summed. That derivation, the ownership facts, and the remaining special-relationship categories are outside this slice.
- **U** — Independent legal review remains pending. The caller must supply legally established share/amount ratios and positive denominators; no ownership attribution or legal conclusion is inferred here.

This self-check is not evidence for the independent adversarial-review axis.
