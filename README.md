<p align="center">
  <img src="assets/header.svg" alt="Al Alif Akash — Python and AI Quality Evaluation" width="100%" />
</p>

<p align="center">
  <a href="https://github.com/akash-decoder/navo-studio">Navo Studio</a> ·
  <a href="https://github.com/akash-decoder/llm-eval-harness">LLM Eval Harness</a> ·
  <a href="https://www.linkedin.com/in/alalif-akash-ai-saas-founder/">Connect on LinkedIn</a>
</p>

I'm **Al Alif Akash**, an AI training and quality evaluation contributor based in Malaysia, pursuing a **Bachelor of Computer Science (Honours) in Artificial Intelligence** at Lincoln University College.

I evaluate AI responses for accuracy, relevance, factual consistency, and instruction adherence, and turn findings into clear, guideline-based feedback. I'm developing my Python engineering skills with a focus on debugging, code review, and reliable evaluation workflows.

### Featured projects

#### [Navo Studio](https://github.com/akash-decoder/navo-studio)

An offline document editor for my `.navo` format, designed to organize documents with structured section annotations. Includes visual and source editing, Windows and browser editions, Markdown/Word/PDF export, and a JavaScript/TypeScript SDK.

[Downloads and releases](https://github.com/akash-decoder/navo-studio/releases) · [Format guide](https://github.com/akash-decoder/navo-studio/blob/main/docs/FORMAT.md)


#### [llm-eval-harness](https://github.com/akash-decoder/llm-eval-harness)

A Python package and CLI for checking how reliably LLM judges grade model outputs.

| Evaluation question | What the project measures |
| --- | --- |
| Does the judge agree with reference labels? | Agreement, mean absolute error, bias, and quadratic-weighted kappa |
| Are repeated scores consistent? | Score variation across repeated runs |
| Do irrelevant name changes affect results? | Counterfactual name swaps against an unchanged-input noise floor |
| Did a prompt change reduce quality? | Paired comparisons with bootstrap confidence intervals |

**Inside:** validated schemas, strict JSON parsing, retries, provider adapters, Markdown reports, CLI commands, and an offline demo. **Verification:** 63 tests passed locally; Ruff checks, formatting, and strict mypy passed.

The demo uses synthetic cases and a heuristic judge. Its results illustrate the checks; they do not establish the quality or fairness of a real model.

#### [DataFlow](https://github.com/akash-decoder/dataflow)

A local Python batch engine that processes CSVs in parallel and resumes from saved SQLite checkpoints. The recorded demo shows five chunks reused and byte-identical output across serial, parallel, and resumed runs.

[Live benchmark and checkpoint replay](https://dataflow-portfolio-mu.vercel.app/)

#### Other projects

| Project | What it does |
| --- | --- |
| [Flowdesk MCP](https://github.com/akash-decoder/flowdesk-mcp) | Local workflow automation with webhooks, transformations, SQLite persistence, delivery tracking and MCP tools. |
| [ProspectDesk MCP](https://github.com/akash-decoder/prospectdesk-mcp) | Local business discovery, lead qualification, CSV import/export and outreach preparation through MCP. |
| [Python ML Metrics Validator](https://github.com/akash-decoder/python-ml-metrics-validator) | Validates classification and regression inputs, preventing silent truncation and invalid scores. |
| [Kairu Roofing Website](https://github.com/akash-decoder/kairu-roofing-webiste-) | Static business website using HTML, CSS and JavaScript. |

### Experience & focus

- **AI Training Expert, micro1 · September 2026–present:** evaluate AI-generated responses against project guidelines and document concise feedback.
- **Review practice:** accuracy and relevance checks, instruction compliance, fact-checking, issue identification, and structured feedback.
- **Current technical study:** Python debugging, NumPy/Pandas, input validation, classification and regression metrics, unit testing, and asynchronous/threaded processing.
- **Exploring:** JAX/JIT and XLA fundamentals, including the difference between compilation time and execution time.

### Learning roadmap

| Planned project | Learning goal |
| --- | --- |
| Threaded DataFrame Processor | Queue workers, graceful shutdown, and safe feature normalization |
| JAX Benchmarking Study | NumPy/JAX comparisons, JIT warm-up, and synchronized timing |

These are planned learning projects. They will be linked here as implementations become available.

### Education & certifications

- **Lincoln University College:** Bachelor of Computer Science (Honours), Artificial Intelligence — in progress.
- **HP LIFE / HP Foundation:** Critical Thinking in the AI Era; Business Analysis Foundations; What Is Generative AI?; Introduction to Claude Cowork.
- **Languages:** Bengali and English.

### Let's connect

I'm interested in Python, AI evaluation, and code review opportunities where clear reasoning and reproducible checks matter.

[LinkedIn →](https://www.linkedin.com/in/alalif-akash-ai-saas-founder/)
