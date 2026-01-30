# Researcher Preset

Optimized for ML/AI research workflows.

## What's Allowed

### Web Access
- arXiv, Papers With Code, OpenReview
- HuggingFace, PyTorch, TensorFlow docs
- GitHub, StackOverflow
- Web search

### Python Ecosystem
- python, pip, uv, conda
- jupyter notebooks
- pytest

### Data & GPU
- wget, curl (download datasets)
- tar, unzip (extract)
- nvidia-smi, gpustat (GPU monitoring)
- htop, ps, free, df (system monitoring)

### Git
- All read operations
- clone, pull, add, commit

## What Requires Confirmation

- `sudo`
- `git push`
- `rm -rf`
- Reading credentials/secrets

## Use Cases

- Running experiments
- Paper implementation
- Dataset preparation
- Model training

## Usage

```bash
cp .claude/settings.json your-project/.claude/
```
