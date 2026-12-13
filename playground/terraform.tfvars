name = "nk-playground"
zone = "fi-hel2"

# Plan names from `make plans`. The disk size must be the one the plan comes with.
controller_plan       = "STARTER-2xCPU-4GB"
controller_storage_gb = 30
worker_plan           = "STARTER-4xCPU-8GB"
worker_storage_gb     = 40

# An egress server is the only way out: for sandboxes, and for the worker's
# own packages and images. The worker has no public interface.
egress_enabled         = true
egress_plan            = "STARTER-1xCPU-2GB"
egress_storage_gb      = 20
worker_public_outbound = false

# Who may reach SSH on the servers and WireGuard on the controller.
# Papertrail's addresses are added here when they get access.
admin_cidrs     = ["188.177.210.193/32"]
wireguard_cidrs = ["188.177.210.193/32"]

ssh_public_key_file = "~/.ssh/id_ed25519.pub"
