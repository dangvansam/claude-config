---
name: sam-python-deep-learning
description: PyTorch deep learning — model classes, training loops, data pipelines, inference predictors, GPU management, experiment tracking. Use when writing, reviewing, refactoring, or scaffolding model training, fine-tuning, evaluation, inference, or data pipeline code.
---

# Python / Deep Learning Style

## Project Structure
```
src/<package>/ml/
  models/
    architectures/
    layers/
  training/
    trainers/
    callbacks/
    losses/
  inference/
    predictors/
    postprocessors/
  data/
    datasets/
    transforms/
    loaders/
  device.py              DeviceManager
configs/
  train.yaml             default run
  model/  data/  trainer/
  experiment/            overrides only what differs from train.yaml
scripts/
  train.py  evaluate.py  export.py
notebooks/               exploration only, move reusable code into src/
data/
  raw/  interim/  processed/      gitignored, raw is never modified
outputs/<run>/           checkpoints, logs, metrics per run, gitignored
tests/ml/
```

## Models
- One `nn.Module` class per file. `forward()` stays short, blocks live in layer classes.
- Hyperparameters in a Pydantic config class, never as loose arguments.
- Model definition knows nothing about training, data loading, or logging.
- Pretrained weights load from `$HF_HOME`. Never download into the repo.

## Training
- `Trainer` class owns the loop. Callbacks for logging, checkpointing, early stopping.
- Everything tunable comes from config: learning rate, batch size, epochs, devices.
- Mixed precision with `torch.amp.autocast` and `GradScaler` by default on GPU.
- Gradient accumulation, resume from checkpoint, deterministic seeding.
- Multi-GPU with `DistributedDataParallel` or `accelerate`, not `DataParallel`.

## Data
- One `Dataset` class per source. Transforms are composable classes.
- `DataLoader` with `num_workers`, `pin_memory=True`, `persistent_workers=True`.
- Split logic in its own class, with a fixed seed and saved split manifests.
- Cache preprocessed features under `data/processed/`.

## Inference
- `Predictor` class: loads the model once, owns the device, exposes `predict` and `predict_batch`.
- `model.eval()` and `torch.inference_mode()` on every inference path.
- Pre and post processing as separate classes.
- Load by version tag or path. `torch.compile` only after measuring a gain.
- Served behind FastAPI: call through `asyncio.to_thread` or a batching queue, never inside the event loop.

## GPU
- `DeviceManager` class is the only place that touches `torch.cuda`: detect, select, report memory.
- Log GPU memory at start, peak, and end of a run.
- CPU fallback must work for tests.
- Free memory between runs: delete references, then `torch.cuda.empty_cache()`.

## Experiment Tracking
- MLflow, W&B, or Opik.
- Log full config, metrics, artifacts, git hash, and seed for every run.

## Logging
- `loguru`, never print. `logger.info("Epoch done epoch={} loss={:.4f}", epoch, loss)`.

## Testing
- Forward pass with dummy input on CPU using a tiny config.
- Data pipeline end to end on a few fixture samples.
- Predictor against known input and output pairs.
