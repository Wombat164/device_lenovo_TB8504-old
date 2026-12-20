#!/sbin/sh
# Reports the stock firmware this ROM runs on (it ships no tz, keymaster or WCNSS
# firmware of its own) and warns when the TrustZone version is not one the ROM
# was tested on. Older firmware is the usual cause of boot loops and of Wi-Fi
# problems; flash the latest Lenovo stock firmware first.
KNOWN_TZ="TZ.BF.4.0.5-00086"
part=/dev/block/bootdevice/by-name/tz
tz=$(grep -a -o -m1 'TZ\.BF\.[0-9.]*-[0-9]*' "$part" 2>/dev/null | head -n1)
[ -n "$tz" ] || tz=unknown
echo "TrustZone firmware: $tz"
for k in $KNOWN_TZ; do
  [ "$tz" = "$k" ] && exit 0
done
echo "WARNING: firmware $tz not tested with this build"
exit 0
