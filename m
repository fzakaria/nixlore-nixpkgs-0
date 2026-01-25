From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Sun, 25 Jan 2026 23:37:12 +0000
Message-ID: <483445.c3797406010@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3797406010
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483445`
Commit: [`af09e57808d93496a927abe628e89a46749b1ed9`](https://github.com/NixOS/nixpkgs/commit/af09e57808d93496a927abe628e89a46749b1ed9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af09e57808d93496a927abe628e89a46749b1ed9..pull/483445/head))
Merge: [`d09c6e7139367047da61d16ad34afc32a1a5dce6`](https://github.com/NixOS/nixpkgs/commit/d09c6e7139367047da61d16ad34afc32a1a5dce6)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21340639023

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 3 packages failed to build:

- _20kly
- _86Box
- _86Box-with-roms

  :white_check_mark: 297 packages built:

- _010editor
- _0x
- _0xffff
- _0xpropo
- _0xproto
- _1fps
- _1oom
- _1oom.doc
- _1password-cli
- _1password-gui
- _1password-gui-beta
- _2048-in-terminal
- _2ship2harkinian
- _3270font
- _389-ds-base
- _3cpio
- _3llo
- _3mux
- _3proxy
- _4d-minesweeper
- _4th
- _4th.man
- _4ti2
- _64gram
- _64tass
- _6tunnel
- _7-segment-font
- _7kaa
- _7z2hashcat
- _7zz
- _7zz-rar
- _90secondportraits
- _915resolution
- _9base
- _9base.man
- _9base.troff
- _9menu
- _9pfs
- _9ptls
- a-keys-path
- adminer
- agorakit
- ayugram-desktop
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- freeipa
- gamma-launcher
- gamma-launcher.dist
- gearlever
- grocy
- kdePackages.bomber
- kdePackages.bomber.debug
- kdePackages.bomber.dev
- kdePackages.bomber.devtools
- kdePackages.bovo
- kdePackages.bovo.debug
- kdePackages.bovo.dev
- kdePackages.bovo.devtools
- kdePackages.granatier
- kdePackages.granatier.debug
- kdePackages.granatier.dev
- kdePackages.granatier.devtools
- kdePackages.kapman
- kdePackages.kapman.debug
- kdePackages.kapman.dev
- kdePackages.kapman.devtools
- kdePackages.katomic
- kdePackages.katomic.debug
- kdePackages.katomic.dev
- kdePackages.katomic.devtools
- kdePackages.kblackbox
- kdePackages.kblackbox.debug
- kdePackages.kblackbox.dev
- kdePackages.kblackbox.devtools
- kdePackages.kblocks
- kdePackages.kblocks.debug
- kdePackages.kblocks.dev
- kdePackages.kblocks.devtools
- kdePackages.kbounce
- kdePackages.kbounce.debug
- kdePackages.kbounce.dev
- kdePackages.kbounce.devtools
- kdePackages.kbreakout
- kdePackages.kbreakout.debug
- kdePackages.kbreakout.dev
- kdePackages.kbreakout.devtools
- kdePackages.kdiamond
- kdePackages.kdiamond.debug
- kdePackages.kdiamond.dev
- kdePackages.kdiamond.devtools
- kdePackages.kfourinline
- kdePackages.kfourinline.debug
- kdePackages.kfourinline.dev
- kdePackages.kfourinline.devtools
- kdePackages.kgoldrunner
- kdePackages.kgoldrunner.debug
- kdePackages.kgoldrunner.dev
- kdePackages.kgoldrunner.devtools
- kdePackages.kigo
- kdePackages.kigo.debug
- kdePackages.kigo.dev
- kdePackages.kigo.devtools
- kdePackages.killbots
- kdePackages.killbots.debug
- kdePackages.killbots.dev
- kdePackages.killbots.devtools
- kdePackages.kiriki
- kdePackages.kiriki.debug
- kdePackages.kiriki.dev
- kdePackages.kiriki.devtools
- kdePackages.kjumpingcube
- kdePackages.kjumpingcube.debug
- kdePackages.kjumpingcube.dev
- kdePackages.kjumpingcube.devtools
- kdePackages.klickety
- kdePackages.klickety.debug
- kdePackages.klickety.dev
- kdePackages.klickety.devtools
- kdePackages.klines
- kdePackages.klines.debug
- kdePackages.klines.dev
- kdePackages.klines.devtools
- kdePackages.kmahjongg
- kdePackages.kmahjongg.debug
- kdePackages.kmahjongg.dev
- kdePackages.kmahjongg.devtools
- kdePackages.kmines
- kdePackages.kmines.debug
- kdePackages.kmines.dev
- kdePackages.kmines.devtools
- kdePackages.knavalbattle
- kdePackages.knavalbattle.debug
- kdePackages.knavalbattle.dev
- kdePackages.knavalbattle.devtools
- kdePackages.knetwalk
- kdePackages.knetwalk.debug
- kdePackages.knetwalk.dev
- kdePackages.knetwalk.devtools
- kdePackages.knights
- kdePackages.knights.debug
- kdePackages.knights.dev
- kdePackages.knights.devtools
- kdePackages.kolf
- kdePackages.kolf.debug
- kdePackages.kolf.dev
- kdePackages.kolf.devtools
- kdePackages.kollision
- kdePackages.kollision.debug
- kdePackages.kollision.dev
- kdePackages.kollision.devtools
- kdePackages.konquest
- kdePackages.konquest.debug
- kdePackages.konquest.dev
- kdePackages.konquest.devtools
- kdePackages.kpat
- kdePackages.kpat.debug
- kdePackages.kpat.dev
- kdePackages.kpat.devtools
- kdePackages.kreversi
- kdePackages.kreversi.debug
- kdePackages.kreversi.dev
- kdePackages.kreversi.devtools
- kdePackages.kshisen
- kdePackages.kshisen.debug
- kdePackages.kshisen.dev
- kdePackages.kshisen.devtools
- kdePackages.ksirk
- kdePackages.ksirk.debug
- kdePackages.ksirk.dev
- kdePackages.ksirk.devtools
- kdePackages.ksnakeduel
- kdePackages.ksnakeduel.debug
- kdePackages.ksnakeduel.dev
- kdePackages.ksnakeduel.devtools
- kdePackages.kspaceduel
- kdePackages.kspaceduel.debug
- kdePackages.kspaceduel.dev
- kdePackages.kspaceduel.devtools
- kdePackages.ksquares
- kdePackages.ksquares.debug
- kdePackages.ksquares.dev
- kdePackages.ksquares.devtools
- kdePackages.ksudoku
- kdePackages.ksudoku.debug
- kdePackages.ksudoku.dev
- kdePackages.ksudoku.devtools
- kdePackages.ktuberling
- kdePackages.ktuberling.debug
- kdePackages.ktuberling.dev
- kdePackages.ktuberling.devtools
- kdePackages.kubrick
- kdePackages.kubrick.debug
- kdePackages.kubrick.dev
- kdePackages.kubrick.devtools
- kdePackages.libkdegames
- kdePackages.libkdegames.debug
- kdePackages.libkdegames.dev
- kdePackages.libkdegames.devtools
- kdePackages.libkmahjongg
- kdePackages.libkmahjongg.debug
- kdePackages.libkmahjongg.dev
- kdePackages.libkmahjongg.devtools
- kdePackages.lskat
- kdePackages.lskat.debug
- kdePackages.lskat.dev
- kdePackages.lskat.devtools
- kdePackages.palapeli
- kdePackages.palapeli.debug
- kdePackages.palapeli.dev
- kdePackages.palapeli.devtools
- kdePackages.picmi
- kdePackages.picmi.debug
- kdePackages.picmi.dev
- kdePackages.picmi.devtools
- kdePackages.skladnik
- kdePackages.skladnik.debug
- kdePackages.skladnik.dev
- kdePackages.skladnik.devtools
- kimai
- kotatogram-desktop
- laravel
- librenms
- materialgram
- movim
- n98-magerun2
- paratest
- part-db
- pdepend
- peazip
- pest
- phel
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.psalm
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.psalm
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- snipe-it
- telegram-desktop
- vimPlugins.phpactor
- voicevox
- yaneuraou
- yazi

---

Error logs: `x86_64-linux`

_86Box
<pre>[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_chips_69000.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_cl54xx.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_et3000.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_et4000.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_et4000w32.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_ht216.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_oak_oti.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_paradise.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_rtg310x.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_ti_cf62011.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_f82c425.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_tvga.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_tgui9440.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_s3.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_s3_virge.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_mga.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/nv/nv_rivatimer.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_bochs_vbe.c.o
[ 89%] Built target vid
make: *** [Makefile:156: all] Error 2</pre>

_86Box-with-roms
<pre>[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_chips_69000.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_cl54xx.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_et3000.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_et4000.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_et4000w32.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_ht216.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_oak_oti.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_paradise.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_rtg310x.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_f82c425.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_ti_cf62011.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_tvga.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_tgui9440.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_s3.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_s3_virge.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_mga.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/nv/nv_rivatimer.c.o
[ 89%] Building C object src/video/CMakeFiles/vid.dir/vid_bochs_vbe.c.o
[ 89%] Built target vid
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 2 packages failed to build:

- _20kly
- _86Box

  :white_check_mark: 293 packages built:

- _0x
- _0xffff
- _0xpropo
- _0xproto
- _1fps
- _1oom
- _1oom.doc
- _1password-cli
- _1password-gui
- _1password-gui-beta
- _2048-in-terminal
- _3270font
- _389-ds-base
- _3cpio
- _3llo
- _3mux
- _3proxy
- _4d-minesweeper
- _4th
- _4th.man
- _4ti2
- _64gram
- _64tass
- _6tunnel
- _7-segment-font
- _7kaa
- _7z2hashcat
- _7zz
- _7zz-rar
- _90secondportraits
- _9base
- _9base.man
- _9base.troff
- _9menu
- _9pfs
- _9ptls
- adminer
- agorakit
- ayugram-desktop
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- freeipa
- gamma-launcher
- gamma-launcher.dist
- gearlever
- grocy
- kdePackages.bomber
- kdePackages.bomber.debug
- kdePackages.bomber.dev
- kdePackages.bomber.devtools
- kdePackages.bovo
- kdePackages.bovo.debug
- kdePackages.bovo.dev
- kdePackages.bovo.devtools
- kdePackages.granatier
- kdePackages.granatier.debug
- kdePackages.granatier.dev
- kdePackages.granatier.devtools
- kdePackages.kapman
- kdePackages.kapman.debug
- kdePackages.kapman.dev
- kdePackages.kapman.devtools
- kdePackages.katomic
- kdePackages.katomic.debug
- kdePackages.katomic.dev
- kdePackages.katomic.devtools
- kdePackages.kblackbox
- kdePackages.kblackbox.debug
- kdePackages.kblackbox.dev
- kdePackages.kblackbox.devtools
- kdePackages.kblocks
- kdePackages.kblocks.debug
- kdePackages.kblocks.dev
- kdePackages.kblocks.devtools
- kdePackages.kbounce
- kdePackages.kbounce.debug
- kdePackages.kbounce.dev
- kdePackages.kbounce.devtools
- kdePackages.kbreakout
- kdePackages.kbreakout.debug
- kdePackages.kbreakout.dev
- kdePackages.kbreakout.devtools
- kdePackages.kdiamond
- kdePackages.kdiamond.debug
- kdePackages.kdiamond.dev
- kdePackages.kdiamond.devtools
- kdePackages.kfourinline
- kdePackages.kfourinline.debug
- kdePackages.kfourinline.dev
- kdePackages.kfourinline.devtools
- kdePackages.kgoldrunner
- kdePackages.kgoldrunner.debug
- kdePackages.kgoldrunner.dev
- kdePackages.kgoldrunner.devtools
- kdePackages.kigo
- kdePackages.kigo.debug
- kdePackages.kigo.dev
- kdePackages.kigo.devtools
- kdePackages.killbots
- kdePackages.killbots.debug
- kdePackages.killbots.dev
- kdePackages.killbots.devtools
- kdePackages.kiriki
- kdePackages.kiriki.debug
- kdePackages.kiriki.dev
- kdePackages.kiriki.devtools
- kdePackages.kjumpingcube
- kdePackages.kjumpingcube.debug
- kdePackages.kjumpingcube.dev
- kdePackages.kjumpingcube.devtools
- kdePackages.klickety
- kdePackages.klickety.debug
- kdePackages.klickety.dev
- kdePackages.klickety.devtools
- kdePackages.klines
- kdePackages.klines.debug
- kdePackages.klines.dev
- kdePackages.klines.devtools
- kdePackages.kmahjongg
- kdePackages.kmahjongg.debug
- kdePackages.kmahjongg.dev
- kdePackages.kmahjongg.devtools
- kdePackages.kmines
- kdePackages.kmines.debug
- kdePackages.kmines.dev
- kdePackages.kmines.devtools
- kdePackages.knavalbattle
- kdePackages.knavalbattle.debug
- kdePackages.knavalbattle.dev
- kdePackages.knavalbattle.devtools
- kdePackages.knetwalk
- kdePackages.knetwalk.debug
- kdePackages.knetwalk.dev
- kdePackages.knetwalk.devtools
- kdePackages.knights
- kdePackages.knights.debug
- kdePackages.knights.dev
- kdePackages.knights.devtools
- kdePackages.kolf
- kdePackages.kolf.debug
- kdePackages.kolf.dev
- kdePackages.kolf.devtools
- kdePackages.kollision
- kdePackages.kollision.debug
- kdePackages.kollision.dev
- kdePackages.kollision.devtools
- kdePackages.konquest
- kdePackages.konquest.debug
- kdePackages.konquest.dev
- kdePackages.konquest.devtools
- kdePackages.kpat
- kdePackages.kpat.debug
- kdePackages.kpat.dev
- kdePackages.kpat.devtools
- kdePackages.kreversi
- kdePackages.kreversi.debug
- kdePackages.kreversi.dev
- kdePackages.kreversi.devtools
- kdePackages.kshisen
- kdePackages.kshisen.debug
- kdePackages.kshisen.dev
- kdePackages.kshisen.devtools
- kdePackages.ksirk
- kdePackages.ksirk.debug
- kdePackages.ksirk.dev
- kdePackages.ksirk.devtools
- kdePackages.ksnakeduel
- kdePackages.ksnakeduel.debug
- kdePackages.ksnakeduel.dev
- kdePackages.ksnakeduel.devtools
- kdePackages.kspaceduel
- kdePackages.kspaceduel.debug
- kdePackages.kspaceduel.dev
- kdePackages.kspaceduel.devtools
- kdePackages.ksquares
- kdePackages.ksquares.debug
- kdePackages.ksquares.dev
- kdePackages.ksquares.devtools
- kdePackages.ksudoku
- kdePackages.ksudoku.debug
- kdePackages.ksudoku.dev
- kdePackages.ksudoku.devtools
- kdePackages.ktuberling
- kdePackages.ktuberling.debug
- kdePackages.ktuberling.dev
- kdePackages.ktuberling.devtools
- kdePackages.kubrick
- kdePackages.kubrick.debug
- kdePackages.kubrick.dev
- kdePackages.kubrick.devtools
- kdePackages.libkdegames
- kdePackages.libkdegames.debug
- kdePackages.libkdegames.dev
- kdePackages.libkdegames.devtools
- kdePackages.libkmahjongg
- kdePackages.libkmahjongg.debug
- kdePackages.libkmahjongg.dev
- kdePackages.libkmahjongg.devtools
- kdePackages.lskat
- kdePackages.lskat.debug
- kdePackages.lskat.dev
- kdePackages.lskat.devtools
- kdePackages.palapeli
- kdePackages.palapeli.debug
- kdePackages.palapeli.dev
- kdePackages.palapeli.devtools
- kdePackages.picmi
- kdePackages.picmi.debug
- kdePackages.picmi.dev
- kdePackages.picmi.devtools
- kdePackages.skladnik
- kdePackages.skladnik.debug
- kdePackages.skladnik.dev
- kdePackages.skladnik.devtools
- kimai
- kotatogram-desktop
- laravel
- librenms
- materialgram
- movim
- n98-magerun2
- paratest
- part-db
- pdepend
- peazip
- pest
- phel
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.psalm
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.psalm
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- snipe-it
- telegram-desktop
- vimPlugins.phpactor
- voicevox
- yaneuraou
- yazi

---

Error logs: `aarch64-linux`

_86Box
<pre>[ 86%] Building C object src/video/CMakeFiles/vid.dir/vid_chips_69000.c.o
[ 86%] Building C object src/video/CMakeFiles/vid.dir/vid_cl54xx.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_et3000.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_et4000.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_et4000w32.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_ht216.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_oak_oti.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_paradise.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_rtg310x.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_f82c425.c.o
[ 87%] Building C object src/video/CMakeFiles/vid.dir/vid_ti_cf62011.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_tvga.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_tgui9440.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_s3.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_s3_virge.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_mga.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/nv/nv_rivatimer.c.o
[ 88%] Building C object src/video/CMakeFiles/vid.dir/vid_bochs_vbe.c.o
[ 88%] Built target vid
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 8 packages failed to build:

- _20kly
- airbuddy
- caido
- jprofiler
- macos-instantview
- perlPackages.DBDOracle (perl5Packages.DBDOracle)
- perlPackages.DBDOracle.devdoc (perl5Packages.DBDOracle.devdoc)
- roam-research

  :white_check_mark: 141 packages built:

- _010editor
- _0x
- _0xpropo
- _0xproto
- _1fps
- _1password-cli
- _1password-gui
- _1password-gui-beta
- _2048-in-terminal
- _3270font
- _3llo
- _3mux
- _4th
- _4th.man
- _4ti2
- _64gram
- _6tunnel
- _7-segment-font
- _7kaa
- _7z2hashcat
- _7zz
- _7zz-rar
- _86Box
- _86Box-with-roms
- _9menu
- _9pfs
- adminer
- agorakit
- aldente
- ayugram-desktop
- baikal
- bartender
- bbedit
- bookstack
- composer-require-checker
- davis
- dbgate
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim
- grocy
- hamrs
- hamrs-pro
- kimai
- kotatogram-desktop
- laravel
- losslesscut-bin
- lunar
- macskk
- materialgram
- meetingbar
- movim
- n98-magerun2
- nosql-workbench
- notesnook
- obsidian
- orbstack
- paperlib
- paratest
- pdepend
- pest
- phel
- php82Extensions.oci8
- php82Extensions.pdo_oci
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.psalm
- php83Extensions.oci8
- php83Extensions.pdo_oci
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.psalm
- phpExtensions.oci8 (php84Extensions.oci8)
- phpExtensions.pdo_oci (php84Extensions.pdo_oci)
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- positron-bin
- postfixadmin
- pretty-php
- protonmail-desktop
- psysh
- quba
- quiet
- roave-backward-compatibility-check
- robo
- signal-desktop-bin
- snipe-it
- tableplus
- telegram-desktop
- unnaturalscrollwheels
- vimPlugins.phpactor
- voicevox
- wechat
- yaneuraou
- yazi

---

Error logs: `aarch64-darwin`

jprofiler
<pre>ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.security.jgss/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.security.jgss/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/LICENSE : ../java.base/LICENSE

Sub items Errors: 142

Archives with Errors: 1

Sub items Errors: 142</pre>

macos-instantview
<pre>Files: 263
Alternate Streams: 3
Alternate Streams Size: 70
Size:       8987623
Compressed: 4361672
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15227-249552977/ in /nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002...
patching script interpreter paths in /nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangeAppsPermission: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstall: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/remove: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstallForAdmin: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/reboot: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangePermission: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectInstantView: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectDriver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionUninstall: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/csmqn1vdvw7c87n5d1fgv51brxdn12rs-instantview-3.22R0002/Applications/Applications points to /nix/build/nix-15227-249552977 directory: /nix/build/nix-15227-249552977/extracted/Applications
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

perlPackages.DBDOracle
<pre>/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_stdio.h:47:3: note: expanded from macro &#x27;sprintf&#x27;
   47 |   __builtin___sprintf_chk (str, 0, __darwin_obsz(str), __VA_ARGS__)
      |   ^
oci8.c:2340:4: warning: &#x27;sprintf&#x27; will always overflow; destination buffer has size 3, but format string expands to at least 4 [-Wformat-overflow]
 2340 |                         sprintf(s_tz_min,&quot;:%02d&quot;, tz_minute);
      |                         ^
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_stdio.h:47:3: note: expanded from macro &#x27;sprintf&#x27;
   47 |   __builtin___sprintf_chk (str, 0, __darwin_obsz(str), __VA_ARGS__)
      |   ^
4 warnings generated.
rm -f blib/arch/auto/DBD/Oracle/Oracle.bundle
LD_RUN_PATH=&quot;/nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib&quot; clang -Wl,-rpath,&quot;/nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib&quot; -bundle -undefined dynamic_lookup -mmacosx-version-min=14.0 -L/no-such-path/lib -fstack-protector-strong  Oracle.o dbdimp.o oci8.o  -o blib/arch/auto/DBD/Oracle/Oracle.bundle  \
   -L/nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib -Wl,-rpath,/nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib -lclntsh   \

chmod 755 blib/arch/auto/DBD/Oracle/Oracle.bundle
nmedit -R ./hints/macos_bundle.syms blib/arch/auto/DBD/Oracle/Oracle.bundle || true
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: nmedit: command not found
Manifying 13 pod documents
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option &quot;-add_rpath /nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib&quot; would duplicate path, file already has LC_RPATH for: /nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option &quot;-add_rpath /nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib&quot; would duplicate path, file already has LC_RPATH for: /nix/store/zg79zrmk46ay7mz77cbmcvrqs6mmrk3g-oracle-instantclient-23.3.0.23.09-lib/lib</pre>
