<p align="center">
  <img src="./icon.svg" alt="ComfyUI" width="64" height="64">
</p>

<h1 align="center">NoctNode ComfyUI</h1>

<p align="center">Build node-based image workflows on an NVIDIA GPU. Verify the editor offline first, then add your own checkpoints.</p>

| Environment | Details |
| --- | --- |
| Version | `0.49.0-py312-cuda13.2-r3` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| CUDA Toolkit | Full CUDA Toolkit 13.2.1 (`nvcc` in `/usr/local/cuda/bin`) · NVIDIA R595+ |
| Editor | ComfyUI 0.49.0 (`/opt/ComfyUI`) · Python 3.12 |
| Runtime | PyTorch 2.15.0 · torchvision 0.29.2 |

Includes the **full CUDA Toolkit and `nvcc`**, GCC/G++, and standard shell tools. Model checkpoints and third-party custom nodes are not bundled; size your VRAM and data disk accordingly.

Choose a **GPU** plan. Under **Preinstalled environment**, select **ComfyUI** and check the version shown above. Once the instance is running, open the web terminal or connect over SSH.

## Check the GPU and start the editor

Pass `--base-directory /home/work/ComfyUI` explicitly so models, custom nodes, and outputs stay on the data disk.

```bash
cd /home/work
mkdir -p /home/work/ComfyUI/models/checkpoints /home/work/ComfyUI/custom_nodes
python -c 'import torch; print(torch.cuda.get_device_name(0), torch.ones(1, device="cuda").item())'
python /opt/ComfyUI/main.py --listen 127.0.0.1 --port 8188 --base-directory /home/work/ComfyUI
```

Expect the GPU name and `1.0`, followed by the local listening address.

## Open ComfyUI on your computer

Keep the editor running. Open a new terminal on **your own computer**, copy the instance's SSH command, insert `-N -L 127.0.0.1:8188:127.0.0.1:8188` after `ssh`, and keep the user, host, and port unchanged. Leave that terminal open and visit `127.0.0.1:8188`.

## Save a test image without downloading weights

1. Create a blank workflow, double-click the canvas, and add **Empty Image** and **Save Image**.
2. Connect **IMAGE** to **images**, pick a color, and click **Run**.
3. Check `/home/work/ComfyUI/output` for the generated PNG.

To run text-to-image workflows, place matching checkpoints in `/home/work/ComfyUI/models/checkpoints`, refresh the browser, and select the checkpoint in **Load Checkpoint**.

## Troubleshooting

**Models not listed?** Confirm `--base-directory /home/work/ComfyUI` was passed and separate diffusion, text encoder, and VAE files are in the folders expected by your nodes.

**Installing custom node Python packages?** System Python keeps `externally-managed-environment` protection. Create a virtual environment that reuses preinstalled packages (`python -m venv --system-site-packages /home/work/ComfyUI/.venv && source /home/work/ComfyUI/.venv/bin/activate`), install node dependencies with `python -m pip install`, and launch `/opt/ComfyUI/main.py` using that environment's `python`.

**Out of GPU memory?** Lower output resolution and batch size, or append `--lowvram` to the launch command.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
