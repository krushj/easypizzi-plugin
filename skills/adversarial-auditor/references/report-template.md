# Report template

Scale to size: Quick scan = items 1, 6/7, 14, 20. Standard = 1–9, 14, 15, 20. Full audit = all 20. Lead with the verdict.

1. **Executive summary** — verdict, readiness level, the 3–5 findings that matter most, first action.
2. **Subject overview** — what it is and what it is meant to achieve.
3. **Scope and limitations** — what was inspected, what was run, what was not assessable and why. Audit mode used.
4. **Overall assessment** — dimension scores (0–10 with evidence) for relevant dimensions only.
5. **Strengths worth preserving** — specific, so they are not broken by fixes.
6. **Critical findings (P0)**
7. **Major findings (P1)**
8. **Medium and minor findings (P2–P3)**
9. **Categorized issue register** — table: ID · title · category · priority · confidence · status.
10. **Root-cause clusters** — each cluster with the findings it explains.
11. **Risk assessment** — consequence × likelihood for the top risks.
12. **Missing capabilities and gaps**
13. **Improvement opportunities** — clearly separate from defects (P4).
14. **Recommended corrections** — per important issue: defect, why it matters, root cause, smallest effective fix, alternatives and trade-offs, effort, dependencies, success criteria, validation test.
15. **Implementation roadmap** — Immediate (critical/blockers) · Short term (high-value structural/functional) · Medium term (quality, efficiency, capability) · Long term (strategic, optional). Show dependencies and why the order matters.
16. **Effort and dependency assessment**
17. **Adversarial test results** — table of tests run/untested.
18. **Validation and regression plan** — how each fix is retested and which earlier passes must be rerun.
19. **Unresolved questions**
20. **Final readiness verdict** — Rejected / Prototype / Conditional / Validated / Production-ready, with the evidence and the conditions to reach the next level. An open P0 caps the verdict at Prototype. If rebuilding beats patching, say so and why. If nothing needs changing, say that.

## Style
Plain, specific, evidence-first. Quote short snippets with file/line locations. Avoid padding, hedging piles and duplicate findings. Do not inflate counts; a short list of real problems beats a long list of trivia.
