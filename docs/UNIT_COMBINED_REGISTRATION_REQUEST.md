# Combined registration request — exact unit evidence repair

- Law: `322CO0000000109`
- Revision: `322CO0000000109_19470627_000000000000000`
- Source digest: `9ff39f03e58b315d04fbb65246dd5a4e64cf8c6a428eae84c53bb49c530816ec`
- Article 3, paragraph 1, sentence 1
- Unit: `NORM|368f77444888dd8e28bda37fa5deb1bae1d03502d1f8c036d2975e32fd768f5e`

This work repairs evidence scope for the already existing `CombinedRegistrationRequest` implementation/spec/tests. The implementation models only permission to combine applications for two or more properties in the same registry-office jurisdiction. The single structure unit representing the article caption is excluded by an exact normative-unit declaration; it is not inferred from article-wide scope. The previous queue history shows FULLY_VERIFIED falling to NOT_STARTED after its verification evidence disappeared. The spec lacked the doc-comment header required by the scope-map generator, and there was no dedicated transcription pin/source-audit gate.

The model does not decide the antecedent cases in articles 1 and 2, registration procedure, or jurisdiction rules. Independent mechanical re-extraction is recorded in `docs/adversarial/reviews-batch-22.md`. Human legal review remains pending.
