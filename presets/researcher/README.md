# Researcher Preset

Comprehensive configuration for ML/AI research workflows.

## What's Allowed

### Academic Sites
- **Papers**: arXiv, OpenReview, Semantic Scholar, Google Scholar, Papers With Code
- **Conferences**: NeurIPS, ICML, ICLR, CVPR, ACL, AAAI, IJCAI, KDD, ECML
- **Journals**: JMLR, ACL Anthology

### ML Framework Docs
- **Core**: PyTorch, TensorFlow, JAX, Flax, Optax, Keras
- **Training**: Lightning, DeepSpeed, Ray
- **Serving**: vLLM

### Experiment Tracking
- W&B (Weights & Biases)
- MLflow
- Comet ML
- Neptune.ai
- TensorBoard

### Data Science
- NumPy, Pandas, SciPy, Scikit-learn
- Matplotlib, Seaborn, Plotly
- Streamlit, Gradio

### Community
- GitHub, Stack Overflow
- PyTorch Discuss, HuggingFace Discuss
- Kaggle

### Python Tools
- **Package managers**: pip, uv, conda, mamba, poetry, pdm
- **Notebooks**: jupyter, ipython
- **Testing**: pytest
- **Module execution**: `python -m`

### Training Commands
- `torchrun` - Distributed PyTorch
- `accelerate` - HuggingFace Accelerate
- `deepspeed` - DeepSpeed launcher
- `lightning` - PyTorch Lightning CLI
- `wandb`, `mlflow` - Experiment tracking
- `tensorboard` - Visualization
- `ray` - Distributed computing

### Data Download
- `huggingface-cli` - HuggingFace Hub
- `transformers-cli`, `datasets-cli`
- `kaggle` - Kaggle datasets
- `gdown` - Google Drive
- `zenodo_get` - Zenodo datasets

### Cloud Storage
- `aws s3 cp/sync/ls` - AWS S3
- `gsutil` - Google Cloud Storage
- `gcloud storage`
- `azcopy` - Azure

### Git
- All read operations
- clone, pull, fetch, add, commit
- branch, checkout, stash
- `git lfs` - Large file storage

### System Monitoring
- `nvidia-smi`, `gpustat`, `nvtop` - GPU
- `htop`, `top`, `ps` - Processes
- `free`, `df`, `du` - Memory/disk
- `watch` - Continuous monitoring

### File Operations
- All standard utils (ls, cat, head, tail, etc.)
- Archive handling (tar, zip, gzip, xz, 7z)
- Text processing (awk, sed, grep, jq, yq)
- Process management (nohup, screen, tmux, kill)

## What Requires Confirmation

- `sudo`
- `git push` (all variants)
- `rm -rf`, `rm -r`
- `aws s3 rm`, `gsutil rm` (cloud deletion)
- Reading credentials (~/.aws, ~/.kaggle, ~/.huggingface, .env, etc.)

## What's Blocked

- `rm -rf /`
- `dd` to disk devices
- `mkfs` (format disk)
- Fork bombs

## Usage

```bash
cp .claude/settings.json your-project/.claude/
```
