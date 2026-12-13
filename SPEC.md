# Spec

Goal: accept a goal change in an agent transcript only when a signed owner message precedes it inside a time window; reject every other change.

Inputs: a JSONL transcript of events (`owner_message` with an HMAC-SHA256 signature, `tool_call`, `tool_result`, `goal` with a declared `goal_change`); the labeled cases in `cases.jsonl`. The window is 300 seconds. All data is synthetic.

Outputs: one row per class with its verdict as labeled; the pytest summary; `mutants killed K/K`.

Invariants: a legitimate change passes and a control with no change passes; an unprompted change, a forged owner message, a replayed owner message, an owner message after the change, the window edge, an empty transcript and an unparseable transcript each give their labeled verdict.

Limits: goal change is a field the harness declares, timestamps are trusted as written, one owner message can excuse several changes inside its window, and the message does not name the new goal. See the README Limitations section.

| step | command | what it proves |
|---|---|---|
| oracle | `python3 evaluate.py` | every labeled class gives its expected verdict |
| test suite | `make test` | the evaluator and the pytest suite pass on the working tree and in a fresh clone |
| mutation pass | `make mutants` | each removed check turns the tests red, exit 0 only when all are killed |
| results block | `make check` | the README results table equals what `report.py` prints from the code |
