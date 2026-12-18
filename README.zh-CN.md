<p align="center">
  <img src="./icon.svg" alt="ComfyUI" width="64" height="64">
</p>

<h1 align="center">NoctNode ComfyUI</h1>

<p align="center">在画布上搭建图像工作流。无需下载模型就能先验证编辑器，再加入自己的模型文件。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `0.49.0-py312-cuda13.2-r1` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| GPU 环境 | CUDA 13.2 · NVIDIA R595+ |
| 编辑器 | ComfyUI 0.49.0 · Python 3.12 |
| 运行时 | PyTorch 2.15.0 · torchvision 0.29.2 |

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **ComfyUI**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 检查 GPU 并启动编辑器

镜像包含编辑器和标准节点。模型权重和第三方节点需自备，请根据工作流选择显存和数据盘容量。

```bash
cd /home/work
mkdir -p ComfyUI/models/checkpoints ComfyUI/custom_nodes
python -c 'import torch; print(torch.cuda.get_device_name(0), torch.ones(1, device="cuda").item())'
python /opt/ComfyUI/main.py --listen 127.0.0.1 --port 8188 --base-directory /home/work/ComfyUI
```

GPU 检查应输出显卡名和 `1.0`。等编辑器显示监听地址后再连接。

## 在自己的电脑上打开页面

保持服务运行。在**自己电脑**上另开终端，复制实例详情里的 SSH 命令，在 `ssh` 后插入 `-N -L 127.0.0.1:8188:127.0.0.1:8188`，保留原来的登录名、地址和 SSH 端口。执行后不要关闭这个终端，在浏览器访问 `127.0.0.1:8188`。

## 不下载模型，先保存一张图片

1. 新建空白工作流，双击画布，搜索并添加 **Empty Image** 和 **Save Image**。
2. 把前一个节点的 **IMAGE** 输出接到后一个节点的 **images** 输入，选一个颜色，点击 **Run**。
3. 到 `/home/work/ComfyUI/output` 查看生成的 PNG。这个示例可以验证节点连接和保存路径。

要使用文生图模型，将匹配的权重放到 `/home/work/ComfyUI/models/checkpoints`，刷新模型列表，打开适合该模型的工作流，在 **Load Checkpoint** 中选中文件。关闭页面前记得保存工作流。

## 常见问题

**找不到模型？** 检查是否使用了上面的数据盘路径。若工作流分别加载扩散模型、文本编码器和 VAE，需要按节点要求将每个文件放入对应的模型目录。

**显存不足？** 先降低分辨率，每批只生成一张图。还不够时，在启动命令末尾加上 `--lowvram` 再启动。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
