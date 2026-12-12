name = "nk-scratch"
zone = "fi-hel2"

# Plan names from `make plans`. The disk size must be the one the plan comes with.
controller_plan       = "SET-FROM-make-plans"
controller_storage_gb = 30
worker_plan           = "SET-FROM-make-plans"
worker_storage_gb     = 40

# First milestone: controller and worker only. The worker keeps a public
# interface (nothing admitted) until there is an egress server to go through.
egress_enabled         = false
worker_public_outbound = true

# Who may reach SSH on the servers and WireGuard on the controller.
admin_cidrs     = ["188.177.210.193/32"]
wireguard_cidrs = ["188.177.210.193/32"]

ssh_public_key_file = "~/.ssh/id_ed25519.pub"
