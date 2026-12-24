# Prerequisites & Day-0 Setup

Before OpenTofu can manage your TrueNAS SCALE machine via the official [`truenas/truenas`](https://registry.terraform.io/providers/truenas/truenas/latest/docs) provider (JSON-RPC 2.0 over WebSocket, TrueNAS 25.04+), you need to complete a few one-time manual steps on the appliance:

1. Install TrueNAS SCALE on your hardware.
2. Perform minimal network setup and create your initial ZFS storage pool(s).
3. Create a dedicated OpenTofu user (or admin API key) for bootstrapping.
4. Verify API access and configure your local environment.

---

## 1. Install TrueNAS SCALE

1. **Download the ISO**: Grab the latest TrueNAS SCALE (25.04+) ISO from [truenas.com/download-truenas-community-edition](https://www.truenas.com/download-truenas-community-edition/) and verify its SHA-256 checksum.
2. **Create bootable media**: Flash the ISO to a USB drive (e.g., `dd`, Balena Etcher, Rufus in DD mode, or Ventoy).
3. **Run the installer**:
   - **Boot pool**: Select one or more dedicated boot drives (mirrored SSDs recommended; avoid USB flash sticks).
   - **Administrator account**: Set a strong password for the administrative user (`truenas_admin`).
   - **Boot mode**: Use UEFI if supported by your motherboard.
4. **Reboot & verify**: Remove the installer media, reboot, and note the IP address shown in the console menu.

---

## 2. Initial Network & Storage Pool Setup

### Management Network

1. Open the Web UI at `https://<truenas-ip>` and sign in as `truenas_admin`.
2. Go to **Network → Interfaces** and assign a **static IP address** (e.g., `192.168.1.20/24`) to your management NIC. Test and save the changes.
3. Under **Network → Global Configuration**, set your hostname, domain (e.g., `lab.internal`), default gateway, and DNS nameservers.

### Create Your Initial ZFS Storage Pool(s)

Creating the physical ZFS pool (disk topology, vdev layout, mirror/RAIDZ choice) is best done once interactively in the UI so you can verify disk serial numbers and prevent accidental data loss:

1. Go to **Storage → Create Pool**.
2. Name the pool (for example, `tank`) and choose your data vdev layout (e.g., Mirrors or RAIDZ1/RAIDZ2).
3. Review the summary and create the pool.

Once the pool exists, OpenTofu can declaratively manage all datasets, zvols, shares, IAM, and data protection tasks on top of it.

---

## 3. Create an OpenTofu API Key

Using an API key instead of interactive password credentials is safer, easier to rotate, and works cleanly with OpenTofu and GitOps tooling.

> **Bootstrap Permissions Note**: Because `stacks/bootstrap` manages system-level settings, IAM, datasets, shares, and scheduled tasks, the bootstrap API key needs a `FULL_ADMIN` user (such as `truenas_admin` or a dedicated `opentofu` admin user). Once bootstrapped, you can use `modules/iam` to create narrower, least-privilege users, privileges, and API keys for day-2 automation (e.g., Kubernetes CSI or backup agents).

### Via the TrueNAS Web UI

1. Click the user icon in the top-right corner and select **My API Keys** (or go to **Credentials → API Keys**).
2. Click **Add**.
3. **Name**: `opentofu-bootstrap`
4. **User**: `truenas_admin` (or your dedicated OpenTofu admin user)
5. Optionally set an expiration date and click **Save**.
6. **Copy the API key immediately** — TrueNAS only displays the secret value once when created.

---

## 4. Verify API Access & Configure Your Local Environment

### Quick Connectivity Check

Verify the TrueNAS WebSocket endpoint is reachable (HTTP `101` upgrade or TLS handshake check):

```bash
curl -kI "https://<truenas-ip>/api/current"
```

### Export Environment Variables for OpenTofu

The `truenas/truenas` provider natively reads these environment variables:

```bash
export TRUENAS_ENDPOINT="wss://<truenas-ip>/api/current"
export TRUENAS_API_KEY="<api-key>"
# Optional: set TRUENAS_USERNAME if using SCRAM-SHA-512 API key auth on newer TrueNAS releases
# export TRUENAS_USERNAME="truenas_admin"
```

If your TrueNAS Web UI uses a self-signed certificate, set `truenas_insecure = true` in `stacks/bootstrap/terraform.tfvars` (or `export TF_VAR_truenas_insecure="true"`).

If you use `mise`, you can place these variables in `~/.mise/.env` (outside the repository) — `mise.toml` automatically loads `~/.mise/.env` with redaction enabled so secrets never get committed to git.
