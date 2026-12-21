#!/usr/bin/env bash
# Download the Triad Magic datasheets into this directory.
# Skips files that are already here. Writes SHA256SUMS so a changed revision shows up in git.
cd "$(dirname "$0")" || exit 1
fail=0
get() { # get <filename> <url>
  if [ -s "$1" ]; then echo "have  $1"; return; fi
  if curl -fsSL --retry 2 -m 120 -A "Mozilla/5.0" -o "$1.part" "$2" \
     && [ "$(head -c 4 "$1.part")" = "%PDF" ]; then
    mv "$1.part" "$1"; echo "ok    $1"
  else
    rm -f "$1.part"; fail=1; echo "FAIL  $1  (open in a browser: $2)"
  fi
}
get MCP3204_DS21298E.pdf  "https://www.microchip.com/content/dam/mchp/documents/APID/ProductDocuments/DataSheets/21298e.pdf"
get MCP4911_DS22248A.pdf  "https://docs.rs-online.com/15a5/0900766b8140ba9e.pdf"
get SSD1306.pdf           "https://cdn.sparkfun.com/assets/learn_tutorials/3/0/8/SSD1306.pdf"
get SparkFun_Micro_OLED_schematic.pdf "https://cdn.sparkfun.com/datasheets/LCD/Monochrome/Micro-OLED-Breakout.pdf"
get iCE40_LP_HX_DS1040.pdf "https://cdn.sparkfun.com/assets/9/d/a/0/7/iCE40LPHXFamilyDataSheet.pdf"
get Alchitry_Cu_schematic.pdf "https://cdn.sparkfun.com/assets/d/5/d/b/a/alchitry_cu_sch_update-2.pdf"
ls ./*.pdf >/dev/null 2>&1 && sha256sum ./*.pdf > SHA256SUMS
exit $fail
