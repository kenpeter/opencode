---
name: evomap-gene-fast-feedback
description: Rapid feedback loops during training — auto-eval at checkpoints, quality gates, hot-reload generation, continuous monitoring. Signals: train, eval, feedback, plateau, degradation, checkpoint.
tags: [feedback, training, eval, quality-gate, hot-reload, monitoring, gep-evolution]
permissions: [shell, read, write]
---

# Gene: Fast Feedback

## Signals (when to activate)
- `train` — any model training is running or starting
- `eval` — evaluation needs to run
- `checkpoint` — checkpoint saved, ready for eval
- `plateau` — loss stopped improving
- `degradation` — loss increasing, model regressing
- `generate` — need to test generation quality
- `feedback` — user asks for training feedback loop

## Strategy

### 1. Pre-training Validation Gate
Before training starts, run a **smoke test**:
```bash
python3 -c "
from tiny_model import TinyConfig, TinyModel
from train import BPETok
cfg = TinyConfig(); model = TinyModel(cfg); tok = BPETok(8192)
ids = tok.encode_prompt('def hello():')
out = model.generate(torch.tensor([ids]).cpu(), max_new_tokens=10, n_loops=4)
decoded = tok.decode(out[0].tolist())
assert len(decoded) > len('def hello():'), 'generate() produces no tokens'
print('PASS: generate() smoke test')
"
```
If smoke test fails → **STOP**. Do not train. Fix the model first.

### 2. Checkpoint Eval Gate
At every `save_every` checkpoint, automatically:
- Load `checkpoints/best.pt`
- Run `eval_code_syntax()` (quick, ~5 seconds)
- Run `eval_real.py` (full code correctness, ~30 seconds)
- Log results to `eval_results.json`
- If code_acc ≥ 0.25 → mark milestone
- If code_acc drops 2 evals in a row → alert plateau

### 3. Quality Gate Thresholds
| Metric | Red (stop) | Yellow (alert) | Green (continue) |
|--------|------------|----------------|------------------|
| val_loss | > 10.0 | increasing 3 evals | decreasing |
| code_acc | 0 after 20k steps | < 0.10 | ≥ 0.10 |
| train_loss | > 8.0 after 5k steps | plateau 5 evals | decreasing |

**Red threshold → stop training, investigate.**

### 4. Hot-Reload Generation Test
After each checkpoint, generate 3 samples and verify they are not degenerate:
```python
prompts = ["def fibonacci(n):", "class Stack:", "import os"]
for p in prompts:
    out = model.generate(ids, max_new_tokens=40, temperature=0.3)
    text = tok.decode(out[0].tolist())
    # Check: not all whitespace, not all same char, has real tokens
    assert len(set(text.strip())) > 3, "Degenerate output detected"
```

### 5. Continuous Monitor Script
Run alongside training:
```bash
# monitor.sh — run in a separate terminal
while true; do
    LATEST=$(tail -1 train_fresh.log)
    STEP=$(echo "$LATEST" | grep -oP 'S\K[0-9]+')
    LOSS=$(echo "$LATEST" | grep -oP 'loss=\K[0-9.]+')
    echo "[$(date +%H:%M)] step=$STEP loss=$LOSS"
    
    # Check for checkpoint eval
    if [ -f checkpoints/best.pt ]; then
        python3 eval_real.py checkpoints/best.pt 2>&1 | tail -1
    fi
    sleep 60
done
```

### 6. Early Stop on Quality
Modify training loop to check generation quality:
```python
if step % args.save_every == 0:
    # Run eval_real.py style check
    n_pass = eval_code_syntax(model, tok, device, n_samples=8)
    if step > 10000 and n_pass == 0:
        print(f"WARNING: code_acc=0 at step {step}, model may have generation bug")
    if step > 20000 and n_pass < 0.10:
        print(f"ALERT: code_acc={n_pass:.2f} at step {step}, consider stopping")
```

## Common Failure Modes (solidified knowledge)
| Symptom | Cause | Fix |
|---------|-------|-----|
| code_acc always 0 | generate() broken (no context for single-token) | Process full sequence each step |
| Output is all spaces | generate() feeds T=1 token, no attention context | Remove start_pos optimization |
| Train loss drops but eval flat | Overfitting or bad eval function | Check eval uses same forward() as train |
| Loss spikes NaN | LR too high or grad explosion | Reduce LR, add grad clip |
| 0% accuracy after 10k steps | Tokenizer/model mismatch | Verify vocab_size matches |

## Constraints
- Smoke test MUST pass before training starts
- Eval gate runs at most every save_every steps (never every step — too slow)
- Monitor script must be killable without affecting training
- Rollback on failure: restore previous checkpoint if new one is worse

## Validation
- Run smoke test and confirm it catches broken generate()
- Verify eval gate runs at checkpoint intervals
- Confirm quality thresholds flag real issues
- Test monitor script alongside training