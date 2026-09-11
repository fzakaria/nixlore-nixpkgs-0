From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {_7zz,_7zip-zstd}/setup-hook.sh: don't extract alternate streams; allow safe parent symlinks; _7zip-zstd: install 7z.so on darwin
Date: Fri, 11 Sep 2026 09:48:56 +0000
Message-ID: <562093.c5632654287@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093#issuecomment-5632654287
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562093`
Commit: `af82473316b0c5c709ca5962d12f23bf79f1829c`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 2 packages failed to build:

- isle-portable
- voicevox

  :white_check_mark: 150 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zz
- _7zz-rar
- adminer
- agorakit
- baikal
- bookstack
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- dumpyara
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- gamma-launcher
- gearlever
- grocy
- invoiceplane
- kdePackages.bomber
- kdePackages.bovo
- kdePackages.granatier
- kdePackages.kapman
- kdePackages.katomic
- kdePackages.kblackbox
- kdePackages.kblocks
- kdePackages.kbounce
- kdePackages.kbreakout
- kdePackages.kdiamond
- kdePackages.kdominate
- kdePackages.kfourinline
- kdePackages.kgoldrunner
- kdePackages.kigo
- kdePackages.killbots
- kdePackages.kiriki
- kdePackages.kjumpingcube
- kdePackages.klickety
- kdePackages.klines
- kdePackages.kmahjongg
- kdePackages.kmines
- kdePackages.knavalbattle
- kdePackages.knetwalk
- kdePackages.knights
- kdePackages.kolf
- kdePackages.kollision
- kdePackages.konquest
- kdePackages.kpat
- kdePackages.kreversi
- kdePackages.kshisen
- kdePackages.ksirk
- kdePackages.ksnakeduel
- kdePackages.kspaceduel
- kdePackages.ksquares
- kdePackages.ksudoku
- kdePackages.ktuberling
- kdePackages.kubrick
- kdePackages.libkdegames
- kdePackages.libkmahjongg
- kdePackages.lskat
- kdePackages.palapeli
- kdePackages.picmi
- kdePackages.skladnik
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
- sculpin
- snipe-it
- speedtest-tracker
- strichliste
- vimPlugins.phpactor
- yaneuraou
- yazi

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 2 packages failed to build:

- isle-portable
- voicevox

  :white_check_mark: 150 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zz
- _7zz-rar
- adminer
- agorakit
- baikal
- bookstack
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- dumpyara
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- gamma-launcher
- gearlever
- grocy
- invoiceplane
- kdePackages.bomber
- kdePackages.bovo
- kdePackages.granatier
- kdePackages.kapman
- kdePackages.katomic
- kdePackages.kblackbox
- kdePackages.kblocks
- kdePackages.kbounce
- kdePackages.kbreakout
- kdePackages.kdiamond
- kdePackages.kdominate
- kdePackages.kfourinline
- kdePackages.kgoldrunner
- kdePackages.kigo
- kdePackages.killbots
- kdePackages.kiriki
- kdePackages.kjumpingcube
- kdePackages.klickety
- kdePackages.klines
- kdePackages.kmahjongg
- kdePackages.kmines
- kdePackages.knavalbattle
- kdePackages.knetwalk
- kdePackages.knights
- kdePackages.kolf
- kdePackages.kollision
- kdePackages.konquest
- kdePackages.kpat
- kdePackages.kreversi
- kdePackages.kshisen
- kdePackages.ksirk
- kdePackages.ksnakeduel
- kdePackages.kspaceduel
- kdePackages.ksquares
- kdePackages.ksudoku
- kdePackages.ktuberling
- kdePackages.kubrick
- kdePackages.libkdegames
- kdePackages.libkmahjongg
- kdePackages.lskat
- kdePackages.palapeli
- kdePackages.picmi
- kdePackages.skladnik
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
- sculpin
- snipe-it
- speedtest-tracker
- strichliste
- vimPlugins.phpactor
- yaneuraou
- yazi

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- airbuddy
- hamrs-pro
- isle-portable
- jprofiler
- perlPackages.DBDOracle (perl5Packages.DBDOracle)
- voicevox

  :white_check_mark: 142 packages built:

- _7zip-zstd
- _7zip-zstd-rar
- _7zz
- _7zz-rar
- adminer
- agorakit
- aldente
- baikal
- bbedit
- caido-desktop
- civicrm
- cmux
- composer-require-checker
- cv
- davis
- dbgate
- deployer
- drupal
- engelsystem
- finetune
- firefly-iii-data-importer
- flarum
- freelens-bin
- ghostty-bin
- grocy
- hamrs
- invoiceplane
- kimai
- kiro
- kitty-bin
- laravel
- linear
- lmstudio
- lunar
- macos-instantview
- macskk
- meetingbar
- movim
- n98-magerun2
- nosql-workbench
- notesnook
- obsidian
- openusage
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
- plezy
- positron-bin
- postfixadmin
- pretty-php
- proton-vpn
- protonmail-desktop
- proxyman
- psysh
- quba
- quiet
- roave-backward-compatibility-check
- robo
- sculpin
- strichliste
- tableplus
- tetrio-desktop
- tinycast
- unnaturalscrollwheels
- vimPlugins.phpactor
- warp-terminal
- wechat
- yaneuraou
- yazi
- yubiswitch

---

Error logs: `aarch64-darwin`

hamrs-pro
<pre>Created = 2026-07-06 18:11:28
Modified = 2026-07-07 00:11:37

  0%     11% 21 - HAMRS Pro 2.52.0-arm64/HAMRS Pro.app/Contents/Resources/app.asar                                                                           20% 21 - HAMRS Pro 2.52.0-arm64/HAMRS Pro.app/Contents/Resources/app.asar                                                                           34% 21 - HAMRS Pro 2.52.0-arm64/HAMRS Pro.app/Contents/Resources/app.asar                                                                           49% 21 - HAMRS Pro 2.52.0-arm64/HAMRS Pro.app/Contents/Resources/app.asar                                                                           58% 754 - HAMRS Pro 2.52.0-arm64/HAMRS P . hes-jvm/lookups/file-to-id.tab                                                                           62% 2465 - HAMRS Pro 2.52.0-arm64/HAMRS Pr . ass_jar/debug/generateDebugRFile                                                                               68% 2585 - HAMRS Pro 2.52.0-arm64/HAMRS P . k/Versions/A/Electron Framework                                                                             76% 2585 - HAMRS Pro 2.52.0-arm64/HAMRS P . k/Versions/A/Electron Framework                                                                             84% 2585 - HAMRS Pro 2.52.0-arm64/HAMRS P . k/Versions/A/Electron Framework                                                                             94% 2697 - HAMRS Pro 2.52.0-arm64/HAMRS  . /Resources/fr.lproj/locale.pak                                                                          Everything is Ok

Folders: 1136
Files: 1629
Size:       678656605
Compressed: 195980700
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1783383097 of file &quot;./HAMRS
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
cp: missing destination file operand after &#x27;/nix/store/wz38wq72qb6zp261zs0qac4pxm7s95g8-hamrs-pro-2.52.0/Applications&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>

jprofiler
<pre>ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.transaction.xa/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.xml/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.xml/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.xml/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.xml.crypto/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.xml.crypto/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/java.xml.crypto/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.accessibility/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.accessibility/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.accessibility/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.attach/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.attach/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.attach/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.charsets/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.charsets/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.charsets/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.crypto.cryptoki/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.crypto.cryptoki/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.crypto.cryptoki/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.crypto.ec/ADDITIONAL_LICENSE_INFO : ../java.base/ADDI</pre>

perlPackages.DBDOracle
<pre>      |                         ^
/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_stdio.h:47:3: note: expanded from macro &#x27;sprintf&#x27;
   47 |   __builtin___sprintf_chk (str, 0, __darwin_obsz(str), __VA_ARGS__)
      |   ^
oci8.c:3964:5: warning: unused variable &#x27;imp_xxh&#x27; [-Wunused-variable]
 3964 |     D_imp_xxh(sth);
      |     ^~~~~~~~~~~~~~
/nix/store/i2j5fk2ivh70n0mm3abd18ys91qslidr-perl5.42.3-DBI-1.651/lib/perl5/site_perl/5.42.3/darwin-thread-multi-2level/auto/DBI/DBIXS.h:378:32: note: expanded from macro &#x27;D_imp_xxh&#x27;
  378 | #define D_imp_xxh(h) D_impdata(imp_xxh, imp_xxh_t, h)
      |                                ^~~~~~~
5 warnings generated.
rm -f blib/arch/auto/DBD/Oracle/Oracle.bundle
LD_RUN_PATH=&quot;/nix/store/d59988ys92rx3jgwfbg5mqwhxgl0ms8p-oracle-instantclient-23.3.0.23.09-lib/lib&quot; clang -Wl,-rpath,&quot;/nix/store/d59988ys92rx3jgwfbg5mqwhxgl0ms8p-oracle-instantclient-23.3.0.23.09-lib/lib&quot; -bundle -undefined dynamic_lookup -mmacosx-version-min=14.0 -L/no-such-path/lib -fstack-protector-strong  Oracle.o dbdimp.o oci8.o  -o blib/arch/auto/DBD/Oracle/Oracle.bundle  \
   -L/nix/store/d59988ys92rx3jgwfbg5mqwhxgl0ms8p-oracle-instantclient-23.3.0.23.09-lib/lib -Wl,-rpath,/nix/store/d59988ys92rx3jgwfbg5mqwhxgl0ms8p-oracle-instantclient-23.3.0.23.09-lib/lib -lclntsh   \

chmod 755 blib/arch/auto/DBD/Oracle/Oracle.bundle
nmedit -R ./hints/macos_bundle.syms blib/arch/auto/DBD/Oracle/Oracle.bundle || true
/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash: line 1: nmedit: command not found
Manifying 13 pod documents
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option &quot;-add_rpath /nix/store/d59988ys92rx3jgwfbg5mqwhxgl0ms8p-oracle-instantclient-23.3.0.23.09-lib/lib&quot; would duplicate path, file already has LC_RPATH for: /nix/store/d59988ys92rx3jgwfbg5mqwhxgl0ms8p-oracle-instantclient-23.3.0.23.09-lib/lib</pre>
