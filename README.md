# XU4-PD2
Install Project Diablo 2 on the Odroid XU4
===========================================
Required Materials:
-------------------------------------------

  An Odroid XU4
  
  SD card <- I used a 16gb
  
  Diablo 2 & LOD Keys
  
  Diablo 2 + LOD & Project Diablo 2 Installers
  
  1 Windows PC With Bitvise/SFTP
  
  A Project Diablo 2 Account
  
-------------------------------------------

Instructions
-------------------------------------------

  Prepare an SD card with the current XU4 [Armbian image](https://armbian.com/boards/odroidxu4).

  Install Diablo 2 + LOD & Project Diablo 2 in a desired location on the windows computer and run the Project Diablo 2 launcher at least once in Windows.

  Set password, create user and connect network in Armbian and note the network address.

  Use Bitvise or other SFTP to copy the Diablo 2 install folder to the XU4 from Windows.

  Install Git and Golang to new Armbian image via ssh or on the console.

    #sudo apt install git golang

  Grab this repo.

    #git clone https://github.com/cjd166/XU4-PD2

  Run the setup.

    #go run main.go

      select 1

    #go run main.go

      Select 2 & reboot

  Match values from ddraw.ini in Diablo 2/Project Diablo 2/ddraw.ini.

  Verify GPU is enabled

    #dmesg | grep -iE "panfrost|mali|drm" | tail -n 10

  Just in case.
   
    #wpctl set-volume @DEFAULT_AUDIO_SINK@ 1.0

  Start PD2

      via ssh

    #xinit ~/start-pd2.sh -- :0 vt1

      console

    #xinit ~/start-pd2.sh

Have fun!

-------------------------------------------

*This is intended for fresh armbian images and is experimental*

*Patches included are intended for offline use and will get you banned from PD2 online*

*Optional USB-SNES controller support*   

  

    
