#!/usr/bin/env bash
set -euo pipefail

echo "[setup] 初始化 Python 虚拟环境与依赖..."

# 1) 选择 Python 版本
PYTHON_BIN="python3"
if ! command -v ${PYTHON_BIN} >/dev/null 2>&1; then
  echo "[error] 未找到 python3，请先安装 Python 3." >&2
  exit 1
fi

# 2) 创建虚拟环境
if [ ! -d ".venv" ]; then
  echo "[setup] 创建虚拟环境 .venv"
  ${PYTHON_BIN} -m venv .venv
fi

source .venv/bin/activate
python -m pip install --upgrade pip

# 3) 安装基础依赖（尽量轻量）
echo "[setup] 安装基础包：jupyterlab、numpy、pandas、scikit-learn、matplotlib、seaborn、pyyaml"
pip install -q jupyterlab notebook ipykernel \
  numpy pandas scikit-learn matplotlib seaborn pyyaml

# 可选：安装更多（按需打开）
# pip install -q torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
# pip install -q tensorflow transformers datasets faiss-cpu

# 4) 注册 Jupyter Kernel
python -m ipykernel install --user --name ai-learning --display-name "ai-learning"

echo "[setup] 完成。使用方法："
echo "  1) source .venv/bin/activate"
echo "  2) jupyter lab  # 或 jupyter notebook"
echo "  3) 在内核下选择 ai-learning"