#!/system/bin/sh
  echo 1 > /sys/module/sec/parameters/recovery_done		#koshi   
if ! applypatch -c EMMC:/dev/block/platform/mtk-msdc.0/by-name/recovery:11538432:e232180e43b00c4ed55b6434e65c6879b7aa0b68; then
  log -t recovery "Installing new recovery image"
  applypatch -b /system/etc/recovery-resource.dat EMMC:/dev/block/platform/mtk-msdc.0/by-name/boot:8042496:0a32a22633e33fd537aac3dca964ef7502046ef3 EMMC:/dev/block/platform/mtk-msdc.0/by-name/recovery e232180e43b00c4ed55b6434e65c6879b7aa0b68 11538432 0a32a22633e33fd537aac3dca964ef7502046ef3:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
  if applypatch -c EMMC:/dev/block/platform/mtk-msdc.0/by-name/recovery:11538432:e232180e43b00c4ed55b6434e65c6879b7aa0b68; then		#koshi
	echo 0 > /sys/module/sec/parameters/recovery_done		#koshi
        log -t recovery "Install new recovery image completed"
        
  if applysig /system/etc/recovery.sig recovery; then
    sync
    log -t recovery "Apply recovery image signature completed"
  else
    log -t recovery "Apply recovery image signature fail!!"
  fi

    
  else
	echo 2 > /sys/module/sec/parameters/recovery_done		#koshi
        log -t recovery "Install new recovery image not completed"
  fi
else
  echo 0 > /sys/module/sec/parameters/recovery_done         #koshi
  log -t recovery "Recovery image already installed"
fi
if ! applypatch -c EMMC:/dev/block/platform/mtk-msdc.0/by-name/tee2:403968:c3224da0b2a9f1d3e12b92820db6f95d3de5c293; then
  log -t recovery "Installing new t-base image"
  applypatch -t /system/etc/trustzone.bin EMMC:/dev/block/platform/mtk-msdc.0/by-name/tee2:403968:c3224da0b2a9f1d3e12b92820db6f95d3de5c293 
else
  log -t recovery "t-base image already installed"
fi
