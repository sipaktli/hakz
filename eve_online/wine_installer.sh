#!/bin/env bash
#:
#: This setup assumes the latest upstream kernel and wine-stagging versions.
#:

#: Path to install EVE to:
EVE_DIR=$HOME/.wine_eve
# Cache directories
DX11_CACHE=$EVE_DIR/cache/dxvk
DX12_CACHE=$EVE_DIR/cache/vkd3d
MESA_CACHE=$EVE_DIR/cache/mesa

#: Setup
mkdir -p $EVE_DIR $DX11_CACHE $DX12_CACHE $MESA_CACHE
cd $EVE_DIR
WINEPREFIX=$EVE_DIR WINEDLLOVERRIDES=winemenubuilder.exe=d wineboot -u

#: We remove symlinks to actual user’s files
for i in Desktop Documents Pictures Music Videos Downloads ; do rm -f $EVE_DIR/drive_c/users/$USER/$i && mkdir $EVE_DIR/drive_c/users/$USER/$i ; done
rm -f $EVE_DIR/drive_c/users/$USER/AppData/Roaming/Microsoft/Windows/Templates

#: Optional but encouraged.
#: Launch winecfg, and under the drives tab, remove all drives but C:
#: Then go to thetab staging and check all the boxes up.
WINEPREFIX=$EVE_DIR winecfg

#: Install prerequisites
WINEPREFIX=$EVE_DIR winetricks -q corefonts d3dcompiler_47 dxvk vcrun2022 msdelta

#: Install gecko
#: Automating this can be a headache, so we do a simple trick: we launch explorer, which will prompt you to install gecko. Say yes, then close explorer.
WINEPREFIX=$EVE_DIR wine iexplore

#: Download and Install EVE
cd $EVE_DIR/drive_c/users/Public/
curl -L -O https://launcher.ccpgames.com/eve-online/release/win32/x64/eve-online-latest+Setup.exe
WINEPREFIX=$EVE_DIR wine eve-online-latest+Setup.exe
