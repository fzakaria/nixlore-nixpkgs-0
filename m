From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _7zz: 25.01 -> 26.00, enable asm, _7zip-zstd: init at 25.01-v1.5.7-R4
Date: Sat, 14 Feb 2026 05:01:12 +0000
Message-ID: <489204.c3900987528@nixpkgs.nixlore.dev>
In-Reply-To: <489204@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204#issuecomment-3900987528
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489204`
Commit: [`198cf639a7cb7a71aa37797b5602cc337e6b2e96`](https://github.com/NixOS/nixpkgs/commit/198cf639a7cb7a71aa37797b5602cc337e6b2e96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/198cf639a7cb7a71aa37797b5602cc337e6b2e96..pull/489204/head))
Merge: [`44ab022c3a5eb54f8337bf825f8aeb97b928cfa9`](https://github.com/NixOS/nixpkgs/commit/44ab022c3a5eb54f8337bf825f8aeb97b928cfa9)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/22009933801

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 1 package failed to build:

- snipe-it

  :white_check_mark: 277 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zip-zstd-rar.doc
- _7zip-zstd.doc
- _7zz
- _7zz-rar
- _7zz-rar.doc
- _7zz.doc
- adminer
- agorakit
- asmc-linux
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
- gamma-launcher
- gamma-launcher.dist
- gearlever
- grocy
- invoiceplane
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
- laravel
- librenms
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
- php85Packages.castor
- php85Packages.composer
- php85Packages.composer-local-repo-plugin
- php85Packages.cyclonedx-php-composer
- php85Packages.grumphp
- php85Packages.phan
- php85Packages.phing
- php85Packages.phive
- php85Packages.php-codesniffer
- php85Packages.php-cs-fixer
- php85Packages.php-parallel-lint
- php85Packages.phpinsights
- php85Packages.phpmd
- php85Packages.psalm
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- uasm
- uasm.doc
- vimPlugins.phpactor
- voicevox
- yaneuraou
- yazi

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 1 package failed to build:

- snipe-it

  :white_check_mark: 276 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zip-zstd-rar.doc
- _7zip-zstd.doc
- _7zz
- _7zz-rar
- _7zz-rar.doc
- _7zz.doc
- adminer
- agorakit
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
- gamma-launcher
- gamma-launcher.dist
- gearlever
- grocy
- invoiceplane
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
- laravel
- librenms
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
- php85Packages.castor
- php85Packages.composer
- php85Packages.composer-local-repo-plugin
- php85Packages.cyclonedx-php-composer
- php85Packages.grumphp
- php85Packages.phan
- php85Packages.phing
- php85Packages.phive
- php85Packages.php-codesniffer
- php85Packages.php-cs-fixer
- php85Packages.php-parallel-lint
- php85Packages.phpinsights
- php85Packages.phpmd
- php85Packages.psalm
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- uasm
- uasm.doc
- vimPlugins.phpactor
- voicevox
- yaneuraou
- yazi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- airbuddy
- febio-studio
- jprofiler
- macos-instantview
- snipe-it

  :white_check_mark: 134 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zip-zstd-rar.doc
- _7zip-zstd.doc
- _7zz
- _7zz-rar
- _7zz-rar.doc
- _7zz.doc
- adminer
- agorakit
- aldente
- baikal
- bbedit
- bookstack
- caido
- composer-require-checker
- davis
- dbgate
- deployer
- drupal
- engelsystem
- febio
- firefly-iii-data-importer
- flarum
- freelens-bin
- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim
- grocy
- hamrs-pro
- invoiceplane
- kimai
- laravel
- losslesscut-bin
- lunar
- macskk
- meetingbar
- mkl
- movim
- n98-magerun2
- nosql-workbench
- notesnook
- obsidian
- orbstack
- paratest
- pdepend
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
- php85Packages.castor
- php85Packages.composer
- php85Packages.composer-local-repo-plugin
- php85Packages.cyclonedx-php-composer
- php85Packages.grumphp
- php85Packages.phan
- php85Packages.phing
- php85Packages.phive
- php85Packages.php-codesniffer
- php85Packages.php-cs-fixer
- php85Packages.php-parallel-lint
- php85Packages.phpinsights
- php85Packages.phpmd
- php85Packages.psalm
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- positron-bin
- postfixadmin
- pretty-php
- protonmail-desktop
- psysh
- python313Packages.mkl-service
- python313Packages.mkl-service.dist
- python314Packages.mkl-service
- python314Packages.mkl-service.dist
- quba
- quiet
- roam-research
- roave-backward-compatibility-check
- robo
- signal-desktop-bin
- tableplus
- unnaturalscrollwheels
- vesta-viewer
- vimPlugins.phpactor
- voicevox
- wechat
- yaneuraou
- yazi

---

Error logs: `x86_64-darwin`

febio-studio
<pre>FAILED: [code=1] CMakeFiles/FEBioStudio.dir/FEBioStudio/MPEGAnimation.cpp.o
/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang++ -DFFMPEG -DHAS_SSH -DHAVE_ZLIB -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_WIDGETS_LIB -DTETLIBRARY -D__APPLE__ -I/nix/build/nix-9751-1905006375/source/build/CMakeFiles/AutoGen/FEBioStudio_autogen/include -I/nix/build/nix-9751-1905006375/source/. -F/nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtCore.framework/Headers -iframework /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/mkspecs/macx-clang -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework/Headers -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtGui.framework/Headers -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtNetwork.framework/Headers -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtOpenGL.framework/Headers -isystem /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtOpenGLWidgets.framework/Headers -O3 -DNDEBUG -std=gnu++17 -isysroot /nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.15 -w -MD -MT CMakeFiles/FEBioStudio.dir/FEBioStudio/MPEGAnimation.cpp.o -MF CMakeFiles/FEBioStudio.dir/FEBioStudio/MPEGAnimation.cpp.o.d -o CMakeFiles/FEBioStudio.dir/FEBioStudio/MPEGAnimation.cpp.o -c /nix/build/nix-9751-1905006375/source/FEBioStudio/MPEGAnimation.cpp
/nix/build/nix-9751-1905006375/source/FEBioStudio/MPEGAnimation.cpp:218:5: error: use of undeclared identifier &#x27;avcodec_close&#x27;; did you mean &#x27;avio_close&#x27;?
  218 |     avcodec_close(av_codec_context);
      |     ^~~~~~~~~~~~~
      |     avio_close
/nix/store/vh9mh1b8l66jn8z2ggsh5mccfjvzmklw-ffmpeg-8.0.1-dev/include/libavformat/avio.h:693:5: note: &#x27;avio_close&#x27; declared here
  693 | int avio_close(AVIOContext *s);
      |     ^
/nix/build/nix-9751-1905006375/source/FEBioStudio/MPEGAnimation.cpp:218:19: error: cannot initialize a parameter of type &#x27;AVIOContext *&#x27; with an lvalue of type &#x27;AVCodecContext *&#x27;
  218 |     avcodec_close(av_codec_context);
      |                   ^~~~~~~~~~~~~~~~
/nix/store/vh9mh1b8l66jn8z2ggsh5mccfjvzmklw-ffmpeg-8.0.1-dev/include/libavformat/avio.h:693:29: note: passing argument to parameter &#x27;s&#x27; here
  693 | int avio_close(AVIOContext *s);
      |                             ^
2 errors generated.
[648/750] Building CXX object CMakeFiles/FEBioStudio.dir/FEBioStudio/LogPanel.cpp.o
[649/750] Building CXX object CMakeFiles/FEBioStudio.dir/FEBioStudio/Logger.cpp.o
[650/750] Building CXX object CMakeFiles/FEBioStudio.dir/FEBioStudio/MainTabBar.cpp.o
ninja: build stopped: subcommand failed.</pre>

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
checking for references to /nix/build/nix-9751-1905006280/ in /nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002...
patching script interpreter paths in /nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangeAppsPermission: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstall: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/remove: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstallForAdmin: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/reboot: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangePermission: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectInstantView: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectDriver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
/nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionUninstall: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/sh&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/q3sv5k2lavxvry7lcq47sk8bvbw3xsgp-instantview-3.22R0002/Applications/Applications points to /nix/build/nix-9751-1905006280 directory: /nix/build/nix-9751-1905006280/extracted/Applications
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- airbuddy
- jprofiler
- macos-instantview
- perlPackages.DBDOracle (perl5Packages.DBDOracle)
- perlPackages.DBDOracle.devdoc (perl5Packages.DBDOracle.devdoc)
- roam-research
- snipe-it

  :white_check_mark: 136 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zip-zstd-rar.doc
- _7zip-zstd.doc
- _7zz
- _7zz-rar
- _7zz-rar.doc
- _7zz.doc
- adminer
- agorakit
- aldente
- baikal
- bbedit
- bookstack
- caido
- composer-require-checker
- davis
- dbgate
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- freelens-bin
- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim
- grocy
- hamrs
- hamrs-pro
- invoiceplane
- kimai
- laravel
- losslesscut-bin
- lunar
- macskk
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
- php85Extensions.oci8
- php85Extensions.pdo_oci
- php85Packages.castor
- php85Packages.composer
- php85Packages.composer-local-repo-plugin
- php85Packages.cyclonedx-php-composer
- php85Packages.grumphp
- php85Packages.phan
- php85Packages.phing
- php85Packages.phive
- php85Packages.php-codesniffer
- php85Packages.php-cs-fixer
- php85Packages.php-parallel-lint
- php85Packages.phpinsights
- php85Packages.phpmd
- php85Packages.psalm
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
- tableplus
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
checking for references to /nix/build/nix-7013-1978920086/ in /nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002...
patching script interpreter paths in /nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangeAppsPermission: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstall: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/remove: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstallForAdmin: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/reboot: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangePermission: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectInstantView: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectDriver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
/nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionUninstall: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/sh&quot;
ERROR: noBrokenSymlinks: the symlink /nix/store/ywnx9k3cjb8i0ylcc4c9162mm2yzzvkp-instantview-3.22R0002/Applications/Applications points to /nix/build/nix-7013-1978920086 directory: /nix/build/nix-7013-1978920086/extracted/Applications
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
LD_RUN_PATH=&quot;/nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib&quot; clang -Wl,-rpath,&quot;/nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib&quot; -bundle -undefined dynamic_lookup -mmacosx-version-min=14.0 -L/no-such-path/lib -fstack-protector-strong  Oracle.o dbdimp.o oci8.o  -o blib/arch/auto/DBD/Oracle/Oracle.bundle  \
   -L/nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib -Wl,-rpath,/nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib -lclntsh   \

chmod 755 blib/arch/auto/DBD/Oracle/Oracle.bundle
nmedit -R ./hints/macos_bundle.syms blib/arch/auto/DBD/Oracle/Oracle.bundle || true
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: nmedit: command not found
Manifying 13 pod documents
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option &quot;-add_rpath /nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib&quot; would duplicate path, file already has LC_RPATH for: /nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option &quot;-add_rpath /nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib&quot; would duplicate path, file already has LC_RPATH for: /nix/store/dz74nz6nzi02m4zwxv7axhp49x07xp2w-oracle-instantclient-23.3.0.23.09-lib/lib</pre>
