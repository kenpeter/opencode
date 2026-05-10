---
name: evomap-gene-training-resilience
description: Crash-resilient training loops with auto-resume checkpointing. Signals: train, resume, checkpoint, crash, died, restart.
tags: [training, resilience, checkpoint, auto-resume, gep-evolution]
permissions: [shell, read, write]
---

# Gene: Training Resilience

## Signals (when to activate)
- `train` / `resume` / `continue` — training needs auto-recovery
- `crash` / `died` / `fail` — training died unexpectedly
- `checkpoint` / `restart` — need crash-proof checkpoints

## Strategy — Crash-Proof Training Loop

### 1. Frequent Checkpoints
Save full state (model + optimizer + scheduler) every `log_every` steps, not just at evaluation intervals:
```python
if step > 0 and step % args.log_every == 0:
    torch.save({
        "model_state": model.state_dict(),
        "optimizer": opt.state_dict(),
        "sched_mode": sched._mode,
        "step": step, "best_loss": best_loss,
        "lr_stall": lr_stall, "peak_lr": sched.peak_lr,
    }, "checkpoints/latest.pt")
```

### 2. Auto-Resume
Always resume from checkpoint if it exists, unless `--fresh` is passed:
```python
has_ckpt = os.path.exists("checkpoints/latest.pt")
should_resume = (args.resume or has_ckpt) and not args.fresh
```

### 3. Wrapper Script
Shell wrapper that auto-restarts training on any exit code until a time limit:
```bash
while true; do
    python3 -u train.py ... --resume
    [ $? -eq 0 ] && break  # completed normally
    sleep 2  # retry on crash
done
```

### 4. Unbuffered Output
Use `-u` flag or `PYTHONUNBUFFERED=1` to prevent log buffering hiding crash output.

## Constraints
- Max checkpoint interval: 200 steps
- Always flush print statements: `print(..., flush=True)`
- Keep at least 2 checkpoints (latest.pt + best.pt)

## Validation
- Verify `checkpoints/latest.pt` is written every log_every steps
- Kill process mid-training, verify `--resume` picks up from last checkpoint
- Check `ps aux | grep train` to confirm auto-restart wrapper works

## Known Patterns (solidified knowledge)
- Dim=1280 model on 12GB GPU: batch_size=2 with `--amp` works
- InfiniteSampler + DataLoader(num_workers=2) avoids randperm OOM
- Checkpoint files: model_state, optimizer, sched_mode, step, best_loss, lr_stall, peak_lr
