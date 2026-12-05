#!/bin/bash
#
# Runs inside the openwrt/ source tree BEFORE `feeds update` / `feeds install`.
# Use it to add or enable extra package feeds.
#

# Uncomment a feed that ships commented-out in feeds.conf.default
# sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add extra feeds (use `src-git`, one per line)
# echo 'src-git helloworld https://github.com/fw876/helloworld' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >> feeds.conf.default
