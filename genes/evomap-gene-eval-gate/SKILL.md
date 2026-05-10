---
name: evomap-gene-eval-gate
description: MANDATORY — After every N training steps, run real code evaluation (generate + compile + execute + test). Halt training if code_acc stays at 0% past threshold. Signals: train, eval, checkpoint, code_acc, quality, halt, stop.
tags: [training, eval, quality-gate, code-generation, mandatory, gep-evolution]
permissions: [shell, read, write]
mandatory: true
load_on: [checkpoint-save, eval-step, task-complete]
---

# Gene: Eval Gate — Real Code Evaluation After N Steps

## Signals (when to activate)
- `train` — training is running or starting
- `eval` — evaluation checkpoint reached
- `checkpoint` — checkpoint saved
- `code_acc=0` — zero code accuracy persists
- `quality` — need quality assessment
- `halt` — training should stop

## MANDATORY: Every N Steps, Run Real Eval

After every `save_every` checkpoint (default 5000 steps), the training script MUST:

### 1. Run `eval_real.py` Against Best Checkpoint

```bash
python3 eval_real.py checkpoints/best.pt
```

This runs 8 code-generation tasks:
- fibonacci, add, is_even, factorial, count_vowels, double, square, max_of_two

### 2. Also Run Syntax-Only Eval (Fast)

```bash
python3 -c "
from tiny_model import TinyConfig, TinyModel
from train import BPETok, eval_code_syntax
import torch
device = 'cuda'
ckpt = torch.load('checkpoints/best.pt', map_location=device, weights_only=False)
cfg = TinyConfig()
model = TinyModel(cfg)
model.load_state_dict(ckpt['model_state'])
model.to(device).eval()
tok = BPETok(8192, 'tokenizer.json')
acc = eval_code_syntax(model, tok, device, n_samples=8)
print(f'code_acc={acc:.2f}')
"
```

### 3. Quality Gates

| Step Range | Condition | Action |
|-----------|-----------|--------|
| 0–10k | code_acc = 0% | Normal, model still learning |
| 10k–30k | code_acc = 0% | **YELLOW** — check if model generates valid def signatures |
| 30k–50k | code_acc = 0% | **RED** — halt training, investigate |
| 50k+ | code_acc = 0% | **HALT** — stop training, something is fundamentally wrong |
| Any | code_acc ≥ 0.10 | **GREEN** — model is improving |
| Any | code_acc ≥ 0.25 | **GREAT** — model can solve simple functions |

### 4. Scoring

Each test case has 3 test inputs with expected outputs. Score:
- **compile_acc**: % of generated functions that compile (syntax valid)
- **test_acc**: % of test cases where the function returns correct output
- **Overall**: `(compile_acc + test_acc) / 2`

### 5. Auto-Halt Implementation

Add to `train.py` inside the `save_every` eval block:

```python
# ── Eval Gate: real code evaluation ──
if step > 0 and step % args.save_every == 0 and step >= 10000:
    import subprocess
    result = subprocess.run(
        ["python3", "eval_real.py", "checkpoints/best.pt"],
        capture_output=True, text=True, timeout=120
    )
    # Parse passes
    passes = result.stdout.count("[PASS]")
    total = result.stdout.count("[PASS]") + result.stdout.count("[FAIL]")
    compile_acc = ...  # count syntax-valid
    print(f"  Eval Gate: {passes}/{total} tests passed, compile_acc={compile_acc:.2f}", flush=True)

    # RED gate: halt if zero accuracy past threshold
    if step >= 30000 and total > 0 and passes == 0:
        if compile_acc < 0.10:
            print(f"  ███ EVAL GATE: HALTING — compile_acc={compile_acc:.2f} at step {step}", flush=True)
            break
```

## Output Format

After each eval gate, print:

```
  ╔══════════════════════════════════════╗
  ║   EVAL GATE — Step XXXXX            ║
  ║   compile: X/8  |  tests: Y/24      ║
  ║   status: GREEN / YELLOW / RED       ║
  ╚══════════════════════════════════════╝
```

## Constraints
- Eval gate runs at most every save_every steps (not every step)
- Timeout: 120 seconds max per eval
- Must not modify model weights during eval
- Must restore model.train() after eval

## Validation
- Run `python3 eval_real.py checkpoints/best.pt` manually
- Verify compile_acc and test_acc are printed
- Verify RED gate halts training when compile_acc < 0.10 past step 30k