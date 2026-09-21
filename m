From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Packages with broken sources
Date: Mon, 21 Sep 2026 00:37:38 +0000
Message-ID: <565384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565384
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the course of my investigation into broken links (#565116), I found the following packages that should be looked into, if anyone is up for it:

## Source changed

- [ ] argus - https://github.com/openargus/argus
- [ ] argus-clients - https://github.com/openargus/clients
- [x] bleur - https://codeberg.org/bleur/bleur #565372
- [ ] boolstuff - http://gvlsywt.cluster051.hosting.ovh.net/dev/boolstuff.html
- [ ] braa - https://github.com/mteg/braa @bycEEE
- [ ] caudec - https://github.com/gcocatre/caudec
- [ ] cbftp - https://cbftp.glftpd.io/
- [ ] clustal-omega - https://github.com/GSLBiotech/clustal-omega @bzizou
- [ ] eplot - https://github.com/chriswolfvision/eplot, homepage at https://chriswolfvision.github.io/www/software/eplot/index.html @bjornfor
- [ ] gatling - https://github.com/p-w/gatling-webserver
- [ ] getxbook - https://njw.name/getxbook/ @obadz
- [ ] gfshare - https://github.com/kinnison/libgfshare @rraval
- [ ] gpgmepp - public access restricted; mirror available at https://github.com/gpg/gpgmepp @dotlambda
- [ ] gpgmeqt - public access restricted; mirror available at https://github.com/gpg/gpgmeqt @dotlambda
- [x] goredo - http://www.goredo.stargrave.org/ @spacefrogg #527897
- [ ] klog - https://github.com/ea4k/klog @pulsation 
- [x] libsrs2 - https://github.com/shevek/libsrs2/; new homepage at https://www.libsrs2.net/ #577863
- [ ] onioncircuits - https://gitlab.tails.net/tails/onioncircuits @wattmto
- [x] pakcs - https://www.curry-lang.org/pakcs/ @t4ccer #566635
- [x] signify - https://codeberg.org/aperezdc/signify @rlupton20 #565393 

## Source is broken

- [x] ~~amrnb - reachable~~
- [x] ~~amrwb - reachable~~
- [x] antiword #565374
- [x] ~~argyllcms - reachable~~
- [x] aspellDicts.en-computers #567990
- [ ] bitscope.chart
- [ ] bitscope.console
- [ ] bitscope.display
- [ ] bitscope.dso
- [ ] bitscope.logic
- [ ] bitscope.meter
- [ ] bitscope.proto
- [ ] bitscope.server
- [x] ccal - fork at https://github.com/liangqi/ccal #578950
- [x] cddiscid #566613
- [ ] cgiserver - claims to be undergoing migration @alyssais
- [x] chipmunk #565373
- [ ] docbook2odf @bjornfor
- [x] djvu2pdf #566584
- [ ] ecopcr #567966
- [ ] em
- [x] gajim #565492
- [ ] getopt
- [x] ~~gigedit - reachable~~
- [ ] gobi_loader - fork at https://github.com/kicer/gobi_loader @0x4A6F
- [x] grepm #566581
- [x] honk @Huy-Ngo #510538
- [ ] hunspellDicts.fr-any #546121
- [ ] hunspellDicts.fr-classique #546121
- [ ] hunspellDicts.fr-moderne #546121
- [ ] hunspellDicts.fr-reforme #546121
- [ ] i810switch
- [x] ~~iftop - reachable~~
- [x] kanif @bzizou #567764
- [x] ~~kzipmix - reachable~~
- [ ] lenpaste
- [x] ~~libgig - reachable~~
- [x] ~~liblscp - reachable~~
- [x] libowfat #578980
- [x] ~~linuxsampler - reachable~~
- [ ] luaPackages.luxio @richardipsum
- [ ] meterbridge @nico202
- [ ] ministat
- [ ] mm
- [x] mysql2ppgsql #566466
- [ ] newlisp @rc-zb #514276
- [ ] nkf @auntieNeo
- [x] nova-filters #566582
- [ ] obex_data_server
- [ ] obitools3 @bzizou #567969
- [ ] pdnsd #566636
- [x] python3Packages.django-admin-datta #566460
- [ ] python3Packages.gyp
- [x] python3Packages.nbxmpp @haansn08 #565492
- [x] python3Packages.omemo-dr #565492
- [ ] rainbowcrack @Tochiaha
- [x] repseek @bzizou #567968
- [x] sd-mux-ctrl @newAM @sarcasticadmin #567673
- [ ] stricat @thoughtpolice
- [x] tamsyn #581375
- [x] tiptop #578967
- [x] ttf-indic @akssri #566077
- [x] ~~tvbrowser - @Yarny0 - only for newsPlugin - reachable~~
- [x] uclibc-ng @aleclearmind #574175
- [x] vdmfec @ar1a #579112
- [ ] vdrsymbols @ck3d

## Other

- [x] python3Packages.misaka - @fgaz - unmaintained, source code deleted - #565604

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565384
