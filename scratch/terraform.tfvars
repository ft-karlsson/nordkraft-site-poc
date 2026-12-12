name = "nk-scratch"
zone = "fi-hel2"

# Plan names from `make plans`. The disk size must be the one the plan comes with.
controller_plan       = "STARTER-2xCPU-4GB"
controller_storage_gb = 30
worker_plan           = "STARTER-4xCPU-8GB"
worker_storage_gb     = 40

# Second milestone: an egress server. Sandboxes leave through it only. The
# worker keeps its public interface (nothing admitted) for one more step.
egress_enabled         = true
egress_plan            = "STARTER-1xCPU-2GB"
egress_storage_gb      = 20
worker_public_outbound = true

# Who may reach SSH on the servers and WireGuard on the controller.
admin_cidrs     = ["188.177.210.193/32"]
wireguard_cidrs = ["188.177.210.193/32"]

ssh_public_key_file = "~/.ssh/id_ed25519.pub"
