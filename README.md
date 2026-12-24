# lab-truenas

OpenTofu modules and documentation for bootstrapping and managing a TrueNAS SCALE machine from a fresh installation using the official [`truenas/truenas`](https://registry.terraform.io/providers/truenas/truenas/latest/docs) provider.

---

## Getting Started

1. Complete the one-time Day-0 setup in the [Prerequisites & Day-0 Setup Guide](docs/prerequisites.md) (install TrueNAS SCALE, create your storage pool(s), and provision an API key).
2. Configure your TrueNAS variables:

   ```bash
   cp stacks/bootstrap/terraform.tfvars.example stacks/bootstrap/terraform.tfvars
   ```

3. Initialize, review, and apply:

   ```bash
   mise run tofu-init
   mise run tofu-plan
   mise run tofu-apply
   ```

---

## Directory Structure

```text
.
├── docs/
│   ├── README.md                  # Documentation index
│   └── prerequisites.md           # Day-0 TrueNAS SCALE install, pool & API key setup
├── modules/
│   ├── data-protection/           # Periodic ZFS snapshot tasks & scheduled pool scrubs
│   ├── datasets/                  # ZFS datasets and zvols
│   ├── iam/                       # Local groups, users, RBAC privileges, and API keys
│   ├── shares-nfs/                # Global NFS config & NFS exports (e.g. for Proxmox/K8s)
│   ├── shares-smb/                # Global SMB config & SMB shares
│   └── system/                    # General settings, NTP servers, services, and SSH hardening
└── stacks/
    └── bootstrap/                 # Root stack composing bootstrap modules for your TrueNAS host
```

---

## Documentation

Extended guides live under [`docs/`](docs/README.md):

- [Prerequisites & Day-0 Setup](docs/prerequisites.md) — Installing TrueNAS SCALE, initial network & ZFS pool setup, and creating an OpenTofu API key.
- [`modules/system`](modules/system/README.md) — General system settings (timezone, HTTPS redirect), NTP servers, service states, and SSH daemon hardening.
- [`modules/iam`](modules/iam/README.md) — Local groups, users, least-privilege RBAC privileges, and scoped API keys.
- [`modules/datasets`](modules/datasets/README.md) — ZFS datasets and zvols on existing pools.
- [`modules/shares-nfs`](modules/shares-nfs/README.md) — Global NFS service configuration and NFS exports.
- [`modules/shares-smb`](modules/shares-smb/README.md) — Global SMB service configuration and SMB shares.
- [`modules/data-protection`](modules/data-protection/README.md) — Periodic ZFS snapshot schedules and pool scrub tasks.
- [`stacks/bootstrap`](stacks/bootstrap/README.md) — Root bootstrap stack usage and variables.

---

## Tooling & Tasks

This repository uses [`mise`](https://mise.jdx.dev/) for tool version management and [`hk`](https://hk.jdx.dev/) for git hooks and linting.

```bash
# Install tools and git hooks
mise run install
```

| Task | Description | Command |
|---|---|---|
| `install` | Install tools, set up git hooks, and apply GitHub repo settings | `hk install --mise` |
| `hk` (or `check`) | Run all linters and hook checks | `hk check --all` |
| `tofu-init [dir]` | Initialize OpenTofu (default: `stacks/bootstrap`) | `tofu -chdir=<dir> init` |
| `tofu-fmt` | Format all OpenTofu files in the repository | `tofu fmt -recursive .` |
| `tofu-validate [dir]` | Validate OpenTofu config (target or all modules/stacks) | `tofu -chdir=<dir> validate` |
| `tofu-plan [dir]` | Plan OpenTofu changes (default: `stacks/bootstrap`) | `tofu -chdir=<dir> plan` |
| `tofu-apply [dir]` | Apply OpenTofu config (default: `stacks/bootstrap`) | `tofu -chdir=<dir> apply` |
| `tofu-destroy [dir]` | Destroy OpenTofu resources (default: `stacks/bootstrap`) | `tofu -chdir=<dir> destroy` |
| `tofu-docs [dir]` | Regenerate OpenTofu README docs (target or all modules/stacks) | `terraform-docs markdown table ...` |
| `trivy-config` | Scan repository for IaC misconfigurations | `trivy config --severity CRITICAL,HIGH --exit-code 1 .` |
| `trivy-fs` | Scan repository filesystem for security vulnerabilities | `trivy fs .` |

---

## Conventional Commits & Releases

Commits follow the [Conventional Commits](https://www.conventionalcommits.org/) specification:

- `feat:` — Triggers a **minor** release.
- `fix:` — Triggers a **patch** release.
- `feat!:` — Triggers a **major** release.
- `chore:`, `docs:`, `ci:`, `test:`, `refactor:` — Maintenance changes (no release bump).

## License

Please refer to the [`LICENSE`](LICENSE) file for details.
