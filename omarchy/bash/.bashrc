# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# --- everything below runs in every bash, including agents and one-off scripts ---

# Container runtime for the Supabase CLI and the docker CLI: use the Docker daemon when it
# answers, otherwise fall back to the rootless Podman socket (same API).
if ! docker info >/dev/null 2>&1 && [ -S "/run/user/$(id -u)/podman/podman.sock" ]; then
  export DOCKER_HOST="unix:///run/user/$(id -u)/podman/podman.sock"
fi

# Arch's `vips` (8.18.x) satisfies sharp's minimum, which sends sharp down its
# build-from-source path and fails. Prefer sharp's prebuilt binaries.
export SHARP_IGNORE_GLOBAL_LIBVIPS=1

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/everduin/.lmstudio/bin"
# End of LM Studio CLI section

