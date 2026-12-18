<p align="center">
  <img src="./icon.svg" alt="ComfyUI" width="64" height="64">
</p>

<h1 align="center">NoctNode ComfyUI</h1>

<p align="center">Compose image workflows on a canvas. Check the editor before downloading any models, then add your own checkpoints.</p>

| Environment | Details |
| --- | --- |
| Version | `0.49.0-py312-cuda13.2-r1` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| GPU runtime | CUDA 13.2 · NVIDIA R595+ |
| Editor | ComfyUI 0.49.0 · Python 3.12 |
| Runtime | PyTorch 2.15.0 · torchvision 0.29.2 |

Choose a **GPU** plan. Under **Preinstalled environment**, select **ComfyUI** and check the version above. Open the web terminal or connect over SSH when the instance is running.

## Check the GPU and start the editor

The image includes the editor and standard nodes. Checkpoints and third-party nodes are separate. Choose VRAM and disk space for the workflow you intend to run.

```bash
cd /home/work
mkdir -p ComfyUI/models/checkpoints ComfyUI/custom_nodes
python -c 'import torch; print(torch.cuda.get_device_name(0), torch.ones(1, device="cuda").item())'
python /opt/ComfyUI/main.py --listen 127.0.0.1 --port 8188 --base-directory /home/work/ComfyUI
```

The GPU check should print your device name and `1.0`. Wait for the editor to report its listening address.

## Open the app on your computer

Keep the service running. In a separate **local** terminal, copy the SSH command from the instance details and insert `-N -L 127.0.0.1:8188:127.0.0.1:8188` immediately after `ssh`. Keep the original login, host and SSH port. Leave that terminal open and visit `127.0.0.1:8188` in your browser.

## Save an image without a model

1. Open a blank workflow. Double-click the canvas and add **Empty Image** and **Save Image**.
2. Connect the first node’s **IMAGE** output to **images** on the second. Set the color to any value and click **Run**.
3. Look in `/home/work/ComfyUI/output` for a PNG. This tests the node connections and output path.

For text-to-image generation, put a compatible checkpoint in `/home/work/ComfyUI/models/checkpoints`. Refresh the model list, open a workflow for that model and select the file in **Load Checkpoint**. Save your workflow before closing the tab.

## Troubleshooting

**No checkpoints listed?** Verify the file is in the data disk path above. A workflow that loads separate diffusion, text encoder and VAE files needs each file in its own model folder.

**Out of memory?** Start with one image at a lower resolution. If needed, restart with `--lowvram` appended to the launch command.

> Keep your files in `/home/work` and back them up outside the instance before destroying it. Closing a terminal does not stop billing for a running instance.
