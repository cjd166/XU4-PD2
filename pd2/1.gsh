sudo fallocate -l 3G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
sudo apt-get update && sudo apt upgrade
sudo apt-get install xorg xserver-xorg-legacy matchbox-window-manager pipewire pipewire-audio pipewire-pulse pipewire-alsa wireplumber rtkit libopenal1 build-essential cmake git g++-mingw-w64-i686 unzip file libssl-dev pkg-config mesa-utils python3-evdev joystick evtest jstest-gtk libsdl2-2.0-0 antimicrox
sudo mkdir -p /tmp/.X11-unix
sudo chmod 1777 /tmp/.X11-unix
sudo usermod -aG tty,video,input,render,audio $USER
mkdir -p $HOME/.config/pipewire/pipewire.conf.d $HOME/.config/pipewire/pipewire-pulse.conf.d $HOME/.config/wireplumber/wireplumber.conf.d

systemctl --user restart pipewire pipewire-pulse wireplumber
git clone https://github.com/ptitSeb/box86
cd box86/
mkdir build 
cd build
cmake .. -DODROIDXU4=1 -DCMAKE_BUILD_TYPE=RelWithDebInfo
make -j3
sudo make install
sudo systemctl restart systemd-binfmt
cd
wget https://github.com/Kron4ek/Wine-Builds/releases/download/8.0.2/wine-8.0.2-x86.tar.xz
tar -xf wine-8.0.2-x86.tar.xz
mv wine-8.0.2-x86 $HOME/wine
sudo ln -s $HOME/wine/bin/wine /usr/local/bin/wine
sudo ln -s $HOME/wine/bin/winecfg /usr/local/bin/winecfg
sudo ln -s $HOME/wine/bin/wineserver /usr/local/bin/wineserver
echo 'export PATH="$HOME/wine/bin:$PATH"' >> $HOME/.bashrc
WINEARCH=win32 WINEPREFIX=$HOME/.wine wine wineboot -u
git clone --depth 1 https://github.com/kcat/dsoal.git
cmake -S dsoal -B dsoal_build -DCMAKE_SYSTEM_NAME=Windows -DCMAKE_C_COMPILER=i686-w64-mingw32-gcc -DCMAKE_CXX_COMPILER=i686-w64-mingw32-g++ -DCMAKE_SHARED_LINKER_FLAGS="-static -static-libgcc -static-libstdc++" -DCMAKE_BUILD_TYPE=Release
cmake --build dsoal_build -j4
cp dsoal_build/dsound.dll "$HOME/.wine/drive_c/windows/system32/"
wget -q "$(curl -s https://api.github.com/repos/kcat/openal-soft/releases/latest | grep -oE 'https://[^"]+-bin\.zip' | head -n 1)" -O openal.zip
unzip -q openal.zip -d openal_out
cp  openal_out/openal-soft-1.25.2-bin/bin/Win32/soft_oal.dll "$HOME/.wine/drive_c/windows/system32/dsoal-aldrv.dll"
wine reg add "HKCU\Software\Wine\DllOverrides" /v "dsound" /t REG_SZ /d "native,builtin" /f
wine reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\winebus" /v "Map Controllers" /t REG_DWORD /d 1 /f
wine reg add "HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\winebus" /v "Enable SDL" /t REG_DWORD /d 1 /f
