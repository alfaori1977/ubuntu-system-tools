#!/usr/bin/env bash
# ============================================================================
# secure-wipe-nvme.sh
#
# IMPORTANT: run this from a LIVE USB (e.g. Ubuntu Desktop live session or
# SystemRescue), NEVER from the OS installed on the disk you are wiping.
# You cannot securely erase a disk while an OS on that same disk is mounted
# and running from it.
#
# Goal: leave the NVMe drive completely blank (no partitions, no data,
# no recoverable remnants) so the next owner can install any OS on it.
#
# Method: NVMe Sanitize command (crypto erase if the drive supports Self-
# Encrypting Drive / SED crypto erase, otherwise block erase). This is the
# correct modern equivalent of ATA Secure Erase for NVMe SSDs — it works at
# the controller level, so it also clears over-provisioned / wear-leveled
# cells that a simple `dd`/`shred` overwrite from the OS can never reach.
# ============================================================================
set -euo pipefail

DISK="/dev/nvme0n1"   # <-- confirm this is correct BEFORE running (see Step 1)

echo "== Step 0: make sure nvme-cli is installed on the live USB =="
command -v nvme >/dev/null 2>&1 || {
  echo "nvme-cli not found. Install it first, e.g.:"
  echo "  sudo apt update && sudo apt install -y nvme-cli   # Debian/Ubuntu live"
  echo "  sudo dnf install -y nvme-cli                      # Fedora/RHEL live"
  exit 1
}

echo "== Step 1: identify the disk — DOUBLE CHECK before continuing =="
lsblk -o NAME,SIZE,MODEL,MOUNTPOINT
echo "---"
sudo nvme list
echo "---"
echo "Target disk is set to: $DISK"
read -rp "Type EXACTLY 'wipe $DISK' to confirm and continue: " CONFIRM
[[ "$CONFIRM" == "wipe $DISK" ]] || { echo "Confirmation text did not match. Aborted, nothing was touched."; exit 1; }

echo "== Step 2: make sure nothing on the disk is mounted or active =="
swapoff -a || true
for part in "${DISK}"p*; do
  [[ -e "$part" ]] && sudo umount "$part" 2>/dev/null || true
done

echo "== Step 3: check what sanitize methods the controller supports =="
sudo nvme id-ctrl "$DISK" | grep -i -A2 "sanicap"

echo "== Step 4: run sanitize =="
# --sanact=4 -> Crypto Erase  (instant, only works if drive is a Self-Encrypting Drive)
# --sanact=2 -> Block Erase   (slower, universally supported fallback)
if sudo nvme sanitize "$DISK" --sanact=4; then
  echo "Crypto Erase started."
else
  echo "Crypto Erase not supported/failed. Falling back to Block Erase..."
  sudo nvme sanitize "$DISK" --sanact=2
fi

echo "== Step 5: monitor progress until it reports completed =="
echo "Press Ctrl+C once status shows 'Sanitize Completed Successfully'."
watch -n 5 "sudo nvme sanitize-log $DISK"

