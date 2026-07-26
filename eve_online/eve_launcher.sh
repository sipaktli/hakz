#!/bin/env bash

# EVE online wine launcher script
# Version 1.0

# Edit as needed.
# Some variables only apply to specific GPUs. What doesn't apply will simply be ignored.

# EVE online wine prefix path.
export WINEPREFIX="$HOME/.wine_eve"
# DXVK configuration file.
export DXVK_CONFIG_FILE="$HOME/.config/dxvk.conf"
# MangoHud configuration file. Optional!
export MANGOHUD_CONFIGFILE="$HOME/.config/mangohud/MangoHud.conf"

# --- General
# DirectX 9/10/11 to Vulkan cache path.
export DXVK_STATE_CACHE_PATH="$WINEPREFIX/cache/dxvk/"
# DirectX 12 to Vulkan cache path.
export VKD3D_SHADER_CACHE_PATH="$WINEPREFIX/cache/vkd3d/"
# DirectX 12. Limit frame rates to the frequency of the display. Additional FPS is waste.
export VKD3D_CONFIG="fps=45"
# Start independent memory pager process. Improves memory response.
export MALLOC_CONF="background_thread:true"

# --- GPU-specific
# Improves GPU stability by forcing VKD3D CBV as raw virtual addresses. AMD and Intel GPUs.
export VKD3D_CONFIG="force_raw_va_cbv"

# DirectX 12 to Vulkan cache. For AMD and Intel GPUs.
export MESA_SHADER_CACHE_DIR="$WINEPREFIX/cache/mesa/"
export MESA_SHADER_CACHE_MAX_SIZE="4G"

# Optimizations for AMD GPUs
# lowers vertex bottlenecks
export RADV_PERFTERRAIN=1
# GPU texture decompresion instead of CPU.
export RADV_DEBUG=novngtc
# Np GPU switching. There is overhead when combining APUs and GPUs. This disables the switching. AMDs only.
export DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1

# Optimizations for nvidia GPUs
# Enables shader cache..
export __GL_SHADER_DISK_CACHE=1
# Prevents nvidia from hoarding CPU threads. Improves responsiveness.
export __GL_YIELD="USLEEP"

# Optimizations for Intel
# Disables LRTC. Compression overhead.
export INTEL_DEBUG=norbc
export INTEL_DEBUG=noccs

# with mangohud
#mangohud gamemoderun wine "C:/users/$USER/AppData/Roaming/Microsoft/Windows/Start Menu/Programs/CCP Games/EVE Online.lnk"

gamemoderun wine "C:/users/$USER/AppData/Roaming/Microsoft/Windows/Start Menu/Programs/CCP Games/EVE Online.lnk"
