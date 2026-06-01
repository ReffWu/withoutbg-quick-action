#!/bin/zsh
set -euo pipefail

sudo rm -f /usr/local/bin/withoutbg-finder
sudo rm -rf "/Library/Services/WithoutBG Remove Background.workflow"
/System/Library/CoreServices/pbs -flush 2>/dev/null || true

echo "Removed the system Quick Action and command wrapper."
echo "Per-user runtime caches are left in place:"
echo "  ~/Library/Application Support/WithoutBGQuickAction"
echo "  ~/.cache/huggingface/hub/models--withoutbg--focus"
