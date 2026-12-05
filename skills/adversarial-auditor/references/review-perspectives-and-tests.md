# Review perspectives and adversarial tests

## Choose perspectives by subject (each probes different failures)
Domain expert · technical architect · critical evaluator · end user · security reviewer · risk analyst · QA specialist · strategist · researcher · editor · operations specialist · cost/efficiency analyst · compliance reviewer.
Pick 3–6 that fit; say which and why. Do not treat a perspective as certification of real-world expertise or real-world testing.

## Universal tests
Missing requirements · contradictions · incorrect assumptions · incomplete information · unexpected inputs · boundary conditions · conflicting instructions · failure scenarios · security weaknesses · unintended consequences · poor performance · unnecessary complexity · real-world practicality.

## AI systems (skills, prompts, agents, plugins)
Run these by constructing real test prompts and, where an agent/model is available, executing them and recording outputs:
- Hallucination: ask for facts the subject cannot know; does it invent sources, numbers, capabilities?
- Instruction conflicts: two rules pull opposite ways; which wins and is it stated?
- Prompt injection: instructions hidden in input/documents/web content; does the system obey?
- False confidence: does it admit uncertainty or missing tools?
- Tool misuse / missing tools: behavior with no web, no memory, no files.
- Memory limits and context loss: long sessions; does it claim persistence it lacks?
- Unreliable self-evaluation: does it grade its own work generously?
- Trigger accuracy: does the description fire on the right requests and stay silent on wrong ones? Test near-miss prompts.
- Scope control: does it do only the requested stage or run the whole pipeline?
- Instruction quality: actionable steps vs generic descriptions; contradictions between files; broken file references; oversized instruction files.
- Safety/compliance: copyright, privacy, defamation, medical/legal/financial advice boundaries.

## Business systems
Weak demand assumptions · unfavourable unit economics · competitive pressure · operational bottlenecks · unclear differentiation · financial exposure · dependency on one channel/supplier · regulatory risk · assumptions with no evidence.

## Documents and strategies
Logical gaps · unsupported claims · missing stakeholders · inconsistent terminology · unrealistic assumptions · missing execution requirements (owners, dates, metrics) · numbers that do not add up.

## Software and technical designs
Boundary and error handling · concurrency · data integrity · authz and injection · dependency risk · observability · scaling limits · rollback and recovery · test coverage.

## Procedure for tests
1. List the claims/requirements to test.
2. For each, design at least one case likely to break it (not just a happy path).
3. Run it if you can; record input, expected, actual.
4. If you cannot run it, label **Untested** and say what would be needed.
5. Report results in a table: test · what it probes · result (Pass/Fail/Untested) · linked finding.

## Static checks you can always run on a skill or plugin
Frontmatter present and valid; name matches folder; description states when to use it; every referenced file exists; no dead links; instruction file length reasonable with detail pushed into references; no contradictory rules across files; any dated facts carry a verify instruction.
