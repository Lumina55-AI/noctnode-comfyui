<p align="center">
  <img src="./icon.svg" alt="ComfyUI" width="64" height="64">
</p>

<h1 align="center">NoctNode ComfyUI</h1>

<p align="center">在画布上搭建图像工作流。无需下载模型就能先验证编辑器，再加入自己的模型文件。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `0.49.0-py312-cuda13.2-r2` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| CUDA 工具链 | 完整 CUDA Toolkit 13.2.1（含 `/usr/local/cuda/bin/nvcc`） · NVIDIA R595+ |
| 编辑器 | ComfyUI 0.49.0（`/opt/ComfyUI`） · Python 3.12 |
| 运行时 | PyTorch 2.15.0 · torchvision 0.29.2 |

镜像包含**完整 CUDA Toolkit 与 `nvcc`**、GCC/G++ 及常用终端工具。模型权重和第三方节点需自备，请按工作流需求选择显存与数据盘容量。

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **ComfyUI**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 检查 GPU 并启动编辑器

显式传入 `--base-directory /home/work/ComfyUI`，让模型、自定义节点和输出图片保存在数据盘。

```bash
cd /home/work
mkdir -p /home/work/ComfyUI/models/checkpoints /home/work/ComfyUI/custom_nodes
python -c 'import torch; print(torch.cuda.get_device_name(0), torch.ones(1, device="cuda").item())'
python /opt/ComfyUI/main.py --listen 127.0.0.1 --port 8188 --base-directory /home/work/ComfyUI
```

GPU 检查应输出显卡名和 `1.0`。等编辑器显示监听地址后再连接。

## 在自己的电脑上打开页面

保持服务运行。在**自己电脑**上另开终端，复制实例详情里的 SSH 命令，在 `ssh` 后插入 `-N -L 127.0.0.1:8188:127.0.0.1:8188`，保留原来的登录名、地址和 SSH 端口。执行后不要关闭这个终端，在浏览器访问 `127.0.0.1:8188`。

## 不下载模型，先保存一张图片

1. 新建空白工作流，双击画布，搜索并添加 **Empty Image** 和 **Save Image**。
2. 把前一个节点的 **IMAGE** 输出接到后一个节点的 **images** 输入，选一个颜色，点击 **Run**。
3. 到 `/home/work/ComfyUI/output` 查看生成的 PNG。

使用文生图模型时，将匹配权重放到 `/home/work/ComfyUI/models/checkpoints`，刷新模型列表，在 **Load Checkpoint** 中选中文件。

## 常见问题

**找不到模型？** 确认启动命令传入了 `--base-directory /home/work/ComfyUI`。分别加载扩散模型、文本编码器和 VAE 时，请放入节点对应的子目录。

**需要为自定义节点安装 Python 依赖？** 系统 Python 保留 `externally-managed-environment` 保护。执行 `python -m venv --system-site-packages /home/work/ComfyUI/.venv && source /home/work/ComfyUI/.venv/bin/activate` 复用预装库并装包，再用该环境的 `python` 启动 `/opt/ComfyUI/main.py`。

**显存不足？** 先降低分辨率与批量大小，或在启动命令末尾加上 `--lowvram`。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
