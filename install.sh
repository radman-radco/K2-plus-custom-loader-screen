#!/bin/sh
# Run on the printer. Expects /mnt/UDISK/loader/{bootlogo.bmp,part0,part1}
SRC=/mnt/UDISK/loader; BAK=/mnt/UDISK/loader_backup
ANIM=/usr/res/boot-play; MNT=/tmp/loader_br
stop() { echo "STOPPED: $1"; mount | grep -q " $MNT " && umount $MNT; exit 1; }

grep -q K2Plus /proc/sys/kernel/hostname || stop "this does not look like a K2 Plus"
[ -d $ANIM/part0 ] && [ -d $ANIM/part1 ] || stop "animation folders not found"
[ -f $SRC/bootlogo.bmp ] || stop "missing $SRC/bootlogo.bmp"
[ -f $SRC/part0/pic_000.jpg ] && [ -f $SRC/part1/pic_000.jpg ] || stop "missing frames"

mkdir -p $MNT $BAK
mount -t vfat /dev/by-name/boot-resource $MNT || stop "cannot mount boot-resource"
[ -f $MNT/bootlogo.bmp ] || stop "no original bootlogo.bmp found"
[ -f $BAK/bootlogo.bmp ] || cp $MNT/bootlogo.bmp $BAK/bootlogo.bmp || stop "backup failed"
[ $(wc -c < $SRC/bootlogo.bmp) -eq $(wc -c < $BAK/bootlogo.bmp) ] || stop "new logo size differs from the original"
cp $SRC/bootlogo.bmp $MNT/bootlogo.bmp && sync && cmp $SRC/bootlogo.bmp $MNT/bootlogo.bmp || stop "logo copy failed; do NOT reboot, run restore.sh"
umount $MNT

rm $ANIM/part0/*.jpg $ANIM/part1/*.jpg
cp $SRC/part0/*.jpg $ANIM/part0/ && cp $SRC/part1/*.jpg $ANIM/part1/ || stop "frame copy failed; run restore.sh"
sync
echo "Done. Run: reboot"
