---
name: sam-python-deep-learning
description: Python deep learning — PyTorch/TensorFlow, model training, inference pipelines, experiment tracking, GPU-optimized code. Use when writing, reviewing, refactoring, or scaffolding PyTorch or TensorFlow training, inference, or data pipeline code.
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
  utils/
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

## Model Design
- One model class per file
- Inherit from nn.Module (PyTorch) or tf.keras.Model
- Keep forward() clean — delegate complex blocks to separate layer classes
- Use config dataclass or Pydantic model for hyperparameters
- Separate model definition from training logic completely

## Training Pipeline
- Trainer class that owns the training loop
- Callback system for logging, checkpointing, early stopping
- Config-driven: learning rate, batch size, epochs from config file
- Use mixed precision training (AMP) by default for GPU
- Gradient accumulation support for large models

## Data Pipeline
- Custom Dataset class per data source
- Transform classes — composable, reusable
- DataLoader with proper num_workers and pin_memory
- Separate train/val/test split logic into its own class

## Inference
- Predictor class that loads model and runs inference
- Batch inference support with configurable batch size
- Pre/post processing as separate classes
- Model versioning — load by version tag or path

## Experiment Tracking
- Use MLflow, W&B, or Opik for experiment tracking
- Log all hyperparameters, metrics, and artifacts
- Reproducibility: seed everything, log git hash and config

## Logging
- `from loguru import logger` — never print()
- Log training progress: epoch, loss, metrics
- Log GPU memory usage at key points
- Short messages: `logger.info("Epoch 5 loss=0.023")`

## Performance
- Profile before optimizing
- Use torch.compile or tf.function for production
- DataLoader prefetching and async data loading
- Model parallelism for large models
- Cache preprocessed data when possible

## Testing
- Test model forward pass with dummy input
- Test data pipeline end-to-end
- Test inference predictor with known input/output pairs
- Use small model configs for fast test runs
