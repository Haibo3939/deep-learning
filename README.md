# AI Learning 项目

一个标准化的在职学习项目骨架，用于高效推进从算法测试到算法开发的转型。

## 项目结构

```
ai-learning/
├── src/                  # 源代码（可扩展为工具库、训练管线等）
│   └── __init__.py
├── configs/              # 配置文件
│   └── settings.yaml
├── scripts/              # 实用脚本
│   └── setup.sh          # 环境初始化与依赖安装
├── reports/              # 学习报告与输出
│   └── weekly_summary.md
├── notebooks/            # 学习笔记模板（Jupyter）
│   ├── week1.ipynb
│   └── week2.ipynb
├── tasks/                # 任务清单（按周）
│   ├── week1_tasks.md
│   └── week2_tasks.md
└── .gitignore
```

## 学习路线指引
- 阶段一：基础（数学、Python、传统机器学习）
- 阶段二：深度学习（PyTorch/TensorFlow、CNN/RNN/LSTM、优化与工程化）
- 阶段三：高级（Self-Attention、Transformer/BERT、Diffusion、RL）

每周目标控制在 6–8 小时，产出一个“小而完整”的可展示成果。

## 环境配置指南
1. 安装依赖与创建虚拟环境：
   ```bash
   bash scripts/setup.sh
   ```
2. 激活虚拟环境：
   ```bash
   source .venv/bin/activate
   ```
3. 注册 Jupyter 内核（脚本已自动完成）：在 Jupyter 中选择内核 `ai-learning`。

## 使用方式
- 首周：打开 `notebooks/week1.ipynb`，按模板完成学习目标与代码练习。
- 对应任务：参考 `tasks/week1_tasks.md`，按优先级与预计耗时执行。
- 输出与复盘：将图表与结论记录到 `reports/weekly_summary.md`。

## 扩展建议
- 在 `src/` 下新增模块（如 `data.py`, `models/`, `train.py`）逐步沉淀通用组件。
- 使用 `configs/settings.yaml` 管理超参与路径，后续可接入 Hydra。
- 在 `scripts/` 下扩展 `run_experiment.sh`、`format.sh` 等统一工程操作。

## 许可
本项目仅用于个人学习与演示，未附加版权许可文件，请按个人需求添加。