# Al Alif Akash

I build workflow tools and ML systems with **Python and TypeScript**, with a focus on testing, reproducibility, and reliability. I’m based in Malaysia and work in AI training and quality evaluation.

## Start here

| Project | What to try | Evidence |
| --- | --- | --- |
| [FlowForge](https://github.com/akash-decoder/flowforge) · [Live demo](https://flowforge-demo-theta.vercel.app/) · [45-second walkthrough](https://github.com/akash-decoder/flowforge#45-second-walkthrough) | Run a branching workflow, inspect its trace, and compare draft and published versions. | A failed run discards staged records. The public demo runs in the browser. |
| [ModelForge](https://github.com/akash-decoder/modelforge) · [Live demo](https://modelforge-blush.vercel.app/) | Replay one of the five misclassified digits. See how the model was selected before the holdout was evaluated. | Browser predictions matched scikit-learn on all 360 held-out samples, including the errors. |
| [RecordMatch](https://github.com/akash-decoder/recordmatch) · [Live demo](https://recordmatch-demo.vercel.app/) · [45-second walkthrough](https://raw.githubusercontent.com/akash-decoder/recordmatch/main/docs/walkthrough.mp4) | Import a CSV in your browser. Inspect why two different people score 99.975% in the household example, then undo a merge or export the cleaned file. | On synthetic FEBRL 3, Python and JavaScript returned identical suggestions and scores. The model found 6,121 of 6,538 duplicate pairs with 47 false alerts. [Reproduce the benchmark](https://github.com/akash-decoder/recordmatch#reproduce-and-test). |
| [DataFlow](https://github.com/akash-decoder/dataflow) · [Live replay](https://dataflow-portfolio-mu.vercel.app/) | Pause and resume a recorded CSV batch. | In an 80,000-row synthetic run, five chunks were reused and the final bytes matched fresh serial and parallel runs. |

**Frontend reviewers:** [Atlas UI source](https://github.com/akash-decoder/atlas-ui) · [Live Storybook](https://atlas-ui-storybook-eta.vercel.app/) · [Keyboard dialog demo](https://atlas-ui-storybook-eta.vercel.app/?path=/story/primitives-dialog--interactive)

## More projects


- [Navo Studio](https://github.com/akash-decoder/navo-studio): Offline document editor and SDK for `.navo` and Markdown. [Try the editor](https://github.com/akash-decoder/navo-studio/releases/tag/v0.6.0) or [inspect a file with linked sections](https://github.com/akash-decoder/navo-studio/blob/v0.6.0/metrics.navo).
- [LLM Eval Harness](https://github.com/akash-decoder/llm-eval-harness): Check judge agreement, score stability and regressions. [Reproduce the paired regression example](https://github.com/akash-decoder/llm-eval-harness#4-regression-between-versions) with synthetic fixtures and an offline grader.
- [Python ML Metrics Validator](https://github.com/akash-decoder/python-ml-metrics-validator): One missing prediction can make naive accuracy look like 100%. [Reproduce the validation check](https://github.com/akash-decoder/python-ml-metrics-validator#reproduce-the-review).
- [Flowdesk MCP](https://github.com/akash-decoder/flowdesk-mcp): Local webhook and MCP delivery. Matching retries return the original run without duplicating records.
- [ProspectDesk MCP](https://github.com/akash-decoder/prospectdesk-mcp): Local prospecting and CSV workflows, with offline import and search.
- [Kairu Roofing](https://github.com/akash-decoder/kairu-roofing-website): Static responsive website demo. Its enquiry flow is not presented as a live customer service.

## Experience & learning

- **AI Training Expert, micro1 · September 2026–present:** Evaluate AI responses for accuracy, consistency and instruction following, and document findings against project guidelines.
- **Lincoln University College:** Bachelor of Computer Science (Honours), Artificial Intelligence, in progress.
- **HP LIFE / HP Foundation:** Critical Thinking in the AI Era; Business Analysis Foundations; What Is Generative AI?; Introduction to Claude Cowork.
- **Languages:** Bengali and English.
- **Exploring next:** JAX benchmarking, including separating compile time from execution time.

[Connect on LinkedIn](https://www.linkedin.com/in/alalif-akash-ai-saas-founder/)
