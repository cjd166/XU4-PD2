sudo apt-get install linux-image-edge-odroidxu4 linux-dtb-edge-odroidxu4
sudo systemctl daemon-reload
sudo systemctl enable --now xu4-performance.service
cd $HOME
sudo chmod +x snes-pd2.py start-pd2.sh equip-gear.py patch-pd2.py
echo "Reboot required"
