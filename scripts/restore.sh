#!/bin/sh
ANIM=/usr/res/boot-play; BAK=/mnt/UDISK/loader_backup/bootlogo.bmp; MNT=/tmp/loader_br
for p in part0 part1; do
  [ -d /rom$ANIM/$p ] || { echo "STOPPED: factory frames not found"; exit 1; }
  rm $ANIM/$p/*.jpg; cp /rom$ANIM/$p/* $ANIM/$p/
done
if [ -f $BAK ]; then
  mkdir -p $MNT
  mount -t vfat /dev/by-name/boot-resource $MNT || { echo "STOPPED: cannot mount"; exit 1; }
  cp $BAK $MNT/bootlogo.bmp && sync && cmp $BAK $MNT/bootlogo.bmp || { echo "STOPPED: logo restore failed, do not reboot"; exit 1; }
  umount $MNT
fi
sync; echo "Done. Run: reboot"
