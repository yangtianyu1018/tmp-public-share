#!/bin/bash

# usage: with_opacity COLOR PERCENT  e.g. $(with_opacity "$NORD11" 50)
with_opacity() {
  local color="$1"
  local pct="$2"
  local alpha
  alpha=$(printf '%02x' $((pct * 255 / 100)))
  echo "0x${alpha}${color:4}"
}

##### Nord Color Palette #####

# -- Polar Night --
NORD0="0xff2e3440"
NORD1="0xff3b4252"
NORD2="0xff434c5e"
NORD3="0xff4c566a"

# -- Snow Storm --
NORD4="0xffd8dee9"
NORD5="0xffe5ecef"
NORD6="0xffeceff4"

# -- Frost --
NORD7="0xff8fbcbb"
NORD8="0xff88c0d0"
NORD9="0xff81a1c1"
NORD10="0xff5e81ac"

# -- Aurora --
NORD11="0xffbf616a"
NORD12="0xffd08770"
NORD13="0xffebcb8b"
NORD14="0xffa3be8c"
NORD15="0xffb48ead"

# -- Primary --
PRIMARY="$NORD8"
ON_PRIMARY="$NORD0"
PRIMARY_CONTAINER="$NORD7"
ON_PRIMARY_CONTAINER="$NORD0"

# -- Secondary --
SECONDARY="$NORD9"
ON_SECONDARY="$NORD6"
SECONDARY_CONTAINER="$NORD10"
ON_SECONDARY_CONTAINER="$NORD6"

# -- Tertiary --
TERTIARY="$NORD15"
ON_TERTIARY="$NORD6"
TERTIARY_CONTAINER="$NORD10"
ON_TERTIARY_CONTAINER="$NORD6"

# -- Surface --
SURFACE="$NORD0"
SURFACE_TRANSPARENT=$(with_opacity "$NORD0" 50)
ON_SURFACE="$NORD6"
# ON_SURFACE_VARIANT="$NORD4"
ON_SURFACE_VARIANT=$(with_opacity "$NORD4" 50)
SURFACE_CONTAINER_LOWEST="$NORD0"
SURFACE_CONTAINER_LOW="$NORD1"
SURFACE_CONTAINER="$NORD1"
SURFACE_CONTAINER_HIGH="$NORD2"
SURFACE_CONTAINER_HIGHEST="$NORD3"

# -- Error --
ERROR="$NORD11"
ON_ERROR="$NORD0"
ERROR_CONTAINER=$(with_opacity "$NORD11" 40)
ON_ERROR_CONTAINER="$NORD0"

# -- Warning --
WARNING="$NORD13"
ON_WARNING="$NORD0"
WARNING_CONTAINER=$(with_opacity "$NORD13" 40)
ON_WARNING_CONTAINER="$NORD0"

# -- Utility --
OUTLINE="$NORD3"
OUTLINE_VARIANT="$NORD2"
TRANSPARENT="0x00000000"

# -- Custom extensions --
CAUTION="$NORD12"                   # Nord12 orange: moderate load (CPU)
SUCCESS="$NORD14"                   # Nord14 green: ok / healthy (battery)

# -- Colorful
COLOR1="$NORD12"
COLOR2="$NORD14"
COLOR3="$NORD15"
COLOR4="$NORD13"
COLOR5="$NORD11"
