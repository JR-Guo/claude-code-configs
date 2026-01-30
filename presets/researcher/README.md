# Researcher Preset / 研究者预设

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

Comprehensive configuration for ML/AI research workflows.

### What's Allowed

#### Academic Sites
- **Papers**: arXiv, OpenReview, Semantic Scholar, Google Scholar, Papers With Code
- **Conferences**: NeurIPS, ICML, ICLR, CVPR, ACL, AAAI, IJCAI, KDD, ECML
- **Journals**: JMLR, ACL Anthology

#### ML Framework Docs
- **Core**: PyTorch, TensorFlow, JAX, Flax, Optax, Keras
- **Training**: Lightning, DeepSpeed, Ray
- **Serving**: vLLM

#### Experiment Tracking
- W&B (Weights & Biases)
- MLflow
- Comet ML
- Neptune.ai
- TensorBoard

#### Data Science
- NumPy, Pandas, SciPy, Scikit-learn
- Matplotlib, Seaborn, Plotly
- Streamlit, Gradio

#### Community
- GitHub, Stack Overflow
- PyTorch Discuss, HuggingFace Discuss
- Kaggle

#### Python Tools
- **Package managers**: pip, uv, conda, mamba, poetry, pdm
- **Notebooks**: jupyter, ipython
- **Testing**: pytest
- **Module execution**: `python -m`

#### Training Commands
- `torchrun` - Distributed PyTorch
- `accelerate` - HuggingFace Accelerate
- `deepspeed` - DeepSpeed launcher
- `lightning` - PyTorch Lightning CLI
- `wandb`, `mlflow` - Experiment tracking
- `tensorboard` - Visualization
- `ray` - Distributed computing

#### Data Download
- `huggingface-cli` - HuggingFace Hub
- `transformers-cli`, `datasets-cli`
- `kaggle` - Kaggle datasets
- `gdown` - Google Drive
- `zenodo_get` - Zenodo datasets

#### Cloud Storage
- `aws s3 cp/sync/ls` - AWS S3
- `gsutil` - Google Cloud Storage
- `gcloud storage`
- `azcopy` - Azure

#### Git
- All read operations
- clone, pull, fetch, add, commit
- branch, checkout, stash
- `git lfs` - Large file storage

#### System Monitoring
- `nvidia-smi`, `gpustat`, `nvtop` - GPU
- `htop`, `top`, `ps` - Processes
- `free`, `df`, `du` - Memory/disk
- `watch` - Continuous monitoring

#### File Operations
- All standard utils (ls, cat, head, tail, etc.)
- Archive handling (tar, zip, gzip, xz, 7z)
- Text processing (awk, sed, grep, jq, yq)
- Process management (nohup, screen, tmux, kill)

### What Requires Confirmation

- `sudo`
- `git push` (all variants)
- `rm -rf`, `rm -r`
- `aws s3 rm`, `gsutil rm` (cloud deletion)
- Reading credentials (~/.aws, ~/.kaggle, ~/.huggingface, .env, etc.)

### What's Blocked

- `rm -rf /`
- `dd` to disk devices
- `mkfs` (format disk)
- Fork bombs

### Usage

```bash
cp .claude/settings.json your-project/.claude/
```

---

<a name="中文"></a>
## 中文

为 ML/AI 研究工作流设计的全面配置。

### 允许操作

#### 学术网站
- **论文**：arXiv、OpenReview、Semantic Scholar、Google Scholar、Papers With Code
- **会议**：NeurIPS、ICML、ICLR、CVPR、ACL、AAAI、IJCAI、KDD、ECML
- **期刊**：JMLR、ACL Anthology

#### ML 框架文档
- **核心**：PyTorch、TensorFlow、JAX、Flax、Optax、Keras
- **训练**：Lightning、DeepSpeed、Ray
- **推理**：vLLM

#### 实验追踪
- W&B (Weights & Biases)
- MLflow
- Comet ML
- Neptune.ai
- TensorBoard

#### 数据科学
- NumPy、Pandas、SciPy、Scikit-learn
- Matplotlib、Seaborn、Plotly
- Streamlit、Gradio

#### 社区
- GitHub、Stack Overflow
- PyTorch 论坛、HuggingFace 论坛
- Kaggle

#### Python 工具
- **包管理器**：pip、uv、conda、mamba、poetry、pdm
- **Notebook**：jupyter、ipython
- **测试**：pytest
- **模块执行**：`python -m`

#### 训练命令
- `torchrun` - 分布式 PyTorch
- `accelerate` - HuggingFace Accelerate
- `deepspeed` - DeepSpeed 启动器
- `lightning` - PyTorch Lightning CLI
- `wandb`、`mlflow` - 实验追踪
- `tensorboard` - 可视化
- `ray` - 分布式计算

#### 数据下载
- `huggingface-cli` - HuggingFace Hub
- `transformers-cli`、`datasets-cli`
- `kaggle` - Kaggle 数据集
- `gdown` - Google Drive
- `zenodo_get` - Zenodo 数据集

#### 云存储
- `aws s3 cp/sync/ls` - AWS S3
- `gsutil` - Google Cloud Storage
- `gcloud storage`
- `azcopy` - Azure

#### Git
- 所有只读操作
- clone、pull、fetch、add、commit
- branch、checkout、stash
- `git lfs` - 大文件存储

#### 系统监控
- `nvidia-smi`、`gpustat`、`nvtop` - GPU
- `htop`、`top`、`ps` - 进程
- `free`、`df`、`du` - 内存/磁盘
- `watch` - 持续监控

#### 文件操作
- 所有标准工具（ls、cat、head、tail 等）
- 压缩处理（tar、zip、gzip、xz、7z）
- 文本处理（awk、sed、grep、jq、yq）
- 进程管理（nohup、screen、tmux、kill）

### 需要确认

- `sudo`
- `git push`（所有变体）
- `rm -rf`、`rm -r`
- `aws s3 rm`、`gsutil rm`（云端删除）
- 读取凭证（~/.aws、~/.kaggle、~/.huggingface、.env 等）

### 禁止执行

- `rm -rf /`
- `dd` 写入磁盘设备
- `mkfs`（格式化磁盘）
- Fork 炸弹

### 使用方法

```bash
cp .claude/settings.json your-project/.claude/
```
