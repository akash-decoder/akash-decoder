# Al Alif Akash

I build **Python and TypeScript tools for AI evaluation, data quality, and workflow reliability**. I work in AI training and quality evaluation and study artificial intelligence in Malaysia.

## Start here: three projects, three checks

### [RecordMatch](https://github.com/akash-decoder/recordmatch) · Machine learning

[Try the household example](https://recordmatch-demo.vercel.app/) · [Watch the 45-second walkthrough](https://raw.githubusercontent.com/akash-decoder/recordmatch/main/docs/walkthrough.mp4) · [Benchmark and limits](https://github.com/akash-decoder/recordmatch/tree/main/research)

Keep two people at the same address separate despite a high match score. Then confirm a genuine duplicate and undo the merge. On a separate synthetic benchmark, the model found **6,121 of 6,538 true pairs** with **47 false alerts**. The app asks for human confirmation rather than treating a model score as permission to merge.

### [LLM Eval Harness](https://github.com/akash-decoder/llm-eval-harness) · AI evaluation

[Reproduce the paired regression](https://github.com/akash-decoder/llm-eval-harness#4-regression-between-versions) · [Passing checks](https://github.com/akash-decoder/llm-eval-harness/actions/runs/49727005666)

Compare two sets of outputs on the same 40 synthetic cases. Evidence grounding worsens in **27 of 40 cases** even though requirement coverage hardly moves. This is an offline reproduction with a rule-based grader, not a live model benchmark.

### [FlowForge](https://github.com/akash-decoder/flowforge) · Full-stack engineering

[Open the browser demo](https://flowforge-demo-theta.vercel.app/) · [Try the rollback walkthrough](https://github.com/akash-decoder/flowforge#45-second-walkthrough)

Run a sample workflow successfully, then remove the required name. The failed run keeps the trace and commits **zero staged records**. The public version runs in the browser with no sign-in.

## More projects

- **[AgentBench Lab](https://agentbench-lab.vercel.app/) · Agent evaluation.** In the COM-05 sandbox, compare the shortcut that attempts a simulated refund before approval (5/7 checks) with the policy script that escalates (7/7). No money moves. The demo uses scripted traces, not live LLM calls.
- **[ModelForge](https://github.com/akash-decoder/modelforge) · ML reproducibility.** The classifier got 355 of 360 holdout examples right. The [browser demo](https://modelforge-blush.vercel.app/) reproduced all 360 predictions, including the five errors.
- **[DataFlow](https://github.com/akash-decoder/dataflow) · Data engineering.** In an 80,000-row synthetic run, recovery reused five saved chunks and produced the same bytes as a fresh run. [Open the recorded replay](https://dataflow-portfolio-mu.vercel.app/).
- **[Atlas UI](https://github.com/akash-decoder/atlas-ui) · Frontend.** [Try the dialog](https://atlas-ui-storybook-eta.vercel.app/?path=/story/primitives-dialog--interactive) with Enter and Escape, and watch focus return to the trigger.
- **[Navo Studio](https://github.com/akash-decoder/navo-studio) · Document tooling.** An offline editor and SDK for `.navo` and Markdown. [Inspect a document with linked sections](https://github.com/akash-decoder/navo-studio/blob/v0.6.0/metrics.navo) or [try the browser editor](https://github.com/akash-decoder/navo-studio/releases/tag/v0.6.0).
- **[BizPilot](https://github.com/akash-decoder/bizpilot) · Store dashboard.** [Hosted app](https://bizpilot-indol-five.vercel.app/login) (sign-in required). The newer inventory and stability work is in [draft PR #2](https://github.com/akash-decoder/bizpilot/pull/2), not production.
- **[Python ML Metrics Validator](https://github.com/akash-decoder/python-ml-metrics-validator) · Data validation.** [Reproduce](https://github.com/akash-decoder/python-ml-metrics-validator#reproduce-the-review) how a missing prediction can make naive accuracy look like 100%.
- **[Flowdesk MCP](https://github.com/akash-decoder/flowdesk-mcp) · Backend reliability.** Repeated webhook events return the original run without duplicating saved records or queued deliveries in the local demo.
- **[ProspectDesk MCP](https://github.com/akash-decoder/prospectdesk-mcp) · CSV workflows.** Try the local import and search without a live map query.
- **[Kairu Roofing](https://github.com/akash-decoder/kairu-roofing-website) · Web design.** A responsive portfolio demo, not a live enquiry service.

## Experience & learning

- **AI Training Expert, micro1 · September 2026–present:** Evaluate AI responses for accuracy, consistency and instruction following, and document findings against project guidelines.
- **Lincoln University College:** Bachelor of Computer Science (Honours), Artificial Intelligence, in progress.
- **HP LIFE / HP Foundation:** Critical Thinking in the AI Era; Business Analysis Foundations; What Is Generative AI?; Introduction to Claude Cowork.
- **Languages:** Bengali and English.
- **Exploring next:** JAX benchmarking, including separating compile time from execution time.

[Connect on LinkedIn](https://www.linkedin.com/in/alalif-akash-ai-saas-founder/)
