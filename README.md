# WithoutBG Quick Action

Finder Quick Action for removing image backgrounds locally on macOS using [`withoutbg`](https://github.com/withoutbg/withoutbg).

Select one or more images in Finder, right-click, choose **WithoutBG Remove Background**, and get transparent PNG files next to the originals.

## What It Does

- Adds a Finder Quick Action named **WithoutBG Remove Background**.
- Processes `PNG`, `JPG`, `JPEG`, and `WebP` files.
- Saves results beside the original image as:

```text
original-name-transparent.png
```

- Runs the actual background removal locally with ONNX models through `withoutbg`.
- Lazily creates a per-user Python runtime on first use.

## Privacy

Image processing is local after the model files are available.

On first use, `withoutbg` may download model files from Hugging Face if they are not already cached. The selected images are not uploaded unless you modify the wrapper to use withoutbg's API mode. This project does not use API mode.

## Requirements

- macOS
- Apple Command Line Tools Python at `/usr/bin/python3`
- Internet access on first use, unless the `withoutbg/focus` Hugging Face models are already cached

## Install From PKG

Download and open the latest `.pkg` from the GitHub releases page.

The package installs:

```text
/usr/local/bin/withoutbg-finder
/Library/Services/WithoutBG Remove Background.workflow
```

Per-user runtime files are created on first use:

```text
~/Library/Application Support/WithoutBGQuickAction/
~/.cache/huggingface/hub/models--withoutbg--focus/
```

If Finder does not show the action immediately, relaunch Finder or log out and back in.

## Build The PKG

```bash
./tools/build-pkg.sh 1.0.0
```

The package will be created in:

```text
dist/WithoutBG-Quick-Action-1.0.0.pkg
```

The package is unsigned by default. macOS may warn users before installation.

## Local Development

Run the wrapper directly:

```bash
./scripts/withoutbg-finder /path/to/image.png
```

Validate the workflow plists:

```bash
plutil -lint installer/Library/Services/WithoutBG\ Remove\ Background.workflow/Contents/Info.plist
plutil -lint installer/Library/Services/WithoutBG\ Remove\ Background.workflow/Contents/Resources/document.wflow
```

## Uninstall

```bash
./tools/uninstall.sh
```

The uninstall script removes the system Quick Action and command wrapper. It leaves per-user caches in place so users can decide whether to remove downloaded models.

To remove per-user runtime and model cache manually:

```bash
rm -rf "$HOME/Library/Application Support/WithoutBGQuickAction"
rm -rf "$HOME/.cache/huggingface/hub/models--withoutbg--focus"
```

## Why Not Use macOS Remove Background?

macOS includes a built-in background removal Quick Action, but results vary by image type. This project provides a separate action backed by `withoutbg` so users can choose which tool works better for their assets.
