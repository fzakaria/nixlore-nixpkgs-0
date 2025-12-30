From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 30 Dec 2025 23:50:59 +0000
Message-ID: <473846.c3700872569@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3700872569
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #473846

**Status**: 551/615 packages passed, 64 failed

The logs for all these packages live here: https://instance-20251227-2125.tail5ca7.ts.net/srcbot/logs/473846/

This was run against b56932f9244e9385edf27ba7f6e1c0af3304adc1

### Failed Packages

| Package | Failed Step |
|---------|-------------|
| linuxKernel.packages.linux_5_10.ecapture | package |
| phpPackages.php-codesniffer | package |
| jwm-settings-manager | package |
| brlcad | package |
| linuxKernel.packages.linux_5_10.jool | package |
| php82Packages.php-codesniffer | package |
| kapacitor | package |
| cbconvert-gui | package |
| php83Packages.php-codesniffer | package |
| linuxKernel.packages.linux_5_10.virtualbox | package |
| php84Packages.php-codesniffer | package |
| php84Packages.box | composerVendor |
| php83Packages.phing | composerVendor |
| gol | fetchedMavenDeps |
| n98-magerun2 | composerVendor |
| voicevox | pnpmDeps |
| go-away | goModules |
| dependency-track | fetchedMavenDeps |
| kicad-small | src |
| welkin | src |
| gonic | goModules |
| phpPackages.box | composerVendor |
| certificate-ripper | src |
| agorakit | composerVendor |
| fnlfmt | src |
| php82Packages.box | composerVendor |
| nzbhydra2 | fetchedMavenDeps |
| kicad-testing-small | src |
| evtest | src |
| plant-it | fetchedMavenDeps |
| php83Packages.box | composerVendor |
| legends-of-equestria | src |
| kicad-unstable | src |
| exificient | fetchedMavenDeps |
| finamp | pubcache |
| librenms | composerVendor |
| filezilla | src |
| php82Packages.phing | composerVendor |
| tika | fetchedMavenDeps |
| jedit | src |
| jogger | cargoDeps |
| anytype-heart | goModules |
| kicad-unstable-small | src |
| wordpressPackages.plugins.so-clean-up-wp-seo | src |
| phpPackages.phing | composerVendor |
| zxing | fetchedMavenDeps |
| php84Packages.phing | composerVendor |
| invidtui | goModules |
| seabird | goModules |
| part-db | src |
| pomerium | goModules |
| tabula-java | fetchedMavenDeps |
| paratest | composerVendor |
| open-pdf-sign | fetchedMavenDeps |
| kicad-testing | src |
| kicad | src |
| zitadel | goModules |
| apx | goModules |
| vatprism | fetchedMavenDeps |
| robo | composerVendor |
| a2jmidid | src |
| wordpressPackages.plugins.lightbox-photoswipe | src |
| plausible | mixFodDeps |
| openllm | src |

551 packages passed
| Package | Steps Built |
|---------|-------------|
| sonar-scanner-cli | fetchedMavenDeps, package |
| lexical | mixFodDeps, package |
| phel | composerVendor, package |
| python312Packages.hatch-jupyter-builder | src, package |
| linuxKernel.packages.linux_5_15.ecapture | goModules, package |
| wordpressPackages.plugins.disable-xml-rpc | src, package |
| fosrl-gerbil | goModules, package |
| orthanc-framework | src, package |
| nodePackages.npm-check-updates | src, npmDeps, package |
| linuxKernel.packages.linux_hardened.virtualbox | src, package |
| scenebuilder | fetchedMavenDeps, package |
| wordpressPackages.plugins.simple-login-captcha | src, package |
| polyglot | fetchedMavenDeps, package |
| php84Packages.phive | composerVendor, package |
| trimmomatic | fetchedMavenDeps, package |
| python313Packages.home-assistant-chip-core | src, package |
| mplayer | src, package |
| netpbm | src, package |
| ex_doc | mixFodDeps, package |
| orthanc-plugin-dicomweb | src, package |
| beam26Packages.ex_doc | mixFodDeps, package |
| php82Packages.phive | composerVendor, package |
| phpunit | composerVendor, package |
| postfixadmin | composerVendor, package |
| linuxKernel.packages.linux_lqx.virtualbox | src, package |
| nagiosPlugins.check_ups_health | src, package |
| linuxPackages_lqx.ecapture | goModules, package |
| python312Packages.home-assistant-chip-core | src, package |
| npm-check-updates | src, npmDeps, package |
| clapper | src, package |
| git-annex | src, package |
| zxfer | src, package |
| linuxKernel.packages.linux_hardened.jool | src, package |
| mswatch | src, package |
| schemaspy | fetchedMavenDeps, package |
| verapdf | fetchedMavenDeps, package |
| k3s | goModules, package |
| wordpressPackages.plugins.wp-gdpr-compliance | src, package |
| php84Packages.php-cs-fixer | composerVendor, package |
| wordpressPackages.plugins.wpforms-lite | src, package |
| davis | composerVendor, package |
| digital | fetchedMavenDeps, package |
| commitlint-rs | src, cargoDeps, package |
| lixPackageSets.stable.nix-fast-build | src, package |
| butterfly | pubcache, package |
| mhabit | pubcache, package |
| wordpressPackages.plugins.static-mail-sender-configurator | src, package |
| mmj2 | fetchedMavenDeps, package |
| linuxPackages_latest.ecapture | goModules, package |
| ymuse | goModules, package |
| textidote | src, package |
| ocaml-pds | src, package |
| chiptrack | src, cargoDeps, package |
| wordpressPackages.plugins.embed-extended | src, package |
| php83Packages.phpmd | composerVendor, package |
| linuxPackages_xanmod_latest.virtualbox | src, package |
| linuxPackages.ecapture | goModules, package |
| pest | composerVendor, package |
| ytdownloader | npmDeps, package |
| lixPackageSets.latest.nix-fast-build | src, package |
| mlmmj | src, package |
| xavs | src, package |
| java-language-server | fetchedMavenDeps, package |
| linuxKernel.packages.linux_lqx.ecapture | goModules, package |
| picocrypt-ng | goModules, package |
| sonar-scanner-cli-minimal | fetchedMavenDeps, package |
| wordpressPackages.plugins.wordpress-seo | src, package |
| beam26Packages.livebook | mixFodDeps, package |
| gpt-box | pubcache, package |
| linuxKernel.packages.linux_6_1.ecapture | goModules, package |
| wordpressPackages.languages.de_DE | src, package |
| nezha | goModules, package |
| ipinfo | src, package |
| wox | goModules, package |
| libreoffice-collabora | src, package |
| grafana | goModules, package |
| matrix-synapse-plugins.matrix-synapse-s3-storage-provider | src, package |
| kubernetes-helmPlugins.helm-dt | src, goModules, package |
| fluffychat-web | pubcache, package |
| diffnav | src, goModules, package |
| dissent | goModules, package |
| php84Packages.psalm | composerVendor, package |
| linuxPackages_xanmod_stable.virtualbox | src, package |
| python313Packages.django_5 | src, package |
| yubikey-agent | goModules, package |
| domination | src, package |
| phylophlan | src, package |
| wordpressPackages.plugins.jetpack-lite | src, package |
| server-box | pubcache, package |
| mkgmap-splitter | src, package |
| protege | fetchedMavenDeps, package |
| quickgui | pubcache, package |
| beam28Packages.ex_doc | mixFodDeps, package |
| linuxPackages_zen.virtualbox | src, package |
| saber | pubcache, package |
| wordpressPackages.plugins.sqlite-database-integration | src, package |
| linuxPackages_xanmod.ecapture | goModules, package |
| piliplus | pubcache, package |
| sbclPackages.qlot-cli | src, package |
| pdfsandwich | src, package |
| unfs3 | src, package |
| simulide_0_4_15 | src, package |
| firezone-server-api | mixFodDeps, package |
| lixPackageSets.lix_2_94.nix-fast-build | src, package |
| linuxKernel.packages.linux_xanmod.ecapture | goModules, package |
| soundalike | goModules, package |
| bluebubbles | pubcache, package |
| python313Packages.pykakasi | src, package |
| wordpressPackages.themes.twentytwentyone | src, package |
| gns3-gui | src, package |
| php82Packages.phpstan | composerVendor, package |
| foxtrotgps | src, package |
| php84Packages.phan | composerRepository, package |
| composer-require-checker | composerVendor, package |
| go-ios | goModules, package |
| lixPackageSets.git.nix-fast-build | src, package |
| linuxKernel.packages.linux_6_6.virtualbox | src, package |
| linuxKernel.packages.linux_6_1.virtualbox | src, package |
| bat-extras.batman | src, package |
| phpPackages.psalm | composerVendor, package |
| snipe-it | composerVendor, package |
| liquidsoap | src, package |
| python313Packages.ruamel-yaml-clib | src, package |
| linuxPackages_zen.ecapture | goModules, package |
| php84Packages.phpmd | composerVendor, package |
| vscode-extensions.ms-vscode.js-debug | src, package |
| linuxPackages_lqx.jool | src, package |
| xine-ui | src, package |
| alisthelper | pubcache, package |
| libretrack | pubcache, package |
| mangayomi | pubcache, package |
| walker | goModules, package |
| php84Packages.composer | composerVendor, package |
| wordpressPackages.plugins.webp-converter-for-media | src, package |
| python312Packages.openvino | src, package |
| linuxKernel.packages.linux_lqx.jool | src, package |
| apksigner | src, package |
| php83Packages.phan | composerRepository, package |
| octavePackages.bim | src, package |
| oneanime | pubcache, package |
| didder | goModules, package |
| wordpressPackages.plugins.hkdev-maintenance-mode | src, package |
| openapi-generator-cli | fetchedMavenDeps, package |
| gle | src, package |
| python312Packages.home-assistant-chip-clusters | src, package |
| python313Packages.django_4 | src, package |
| tests.haskell.cabalSdist.helloFromCabalSdist | src, package |
| linuxKernel.packages.linux_xanmod_stable.ecapture | goModules, package |
| runelite | fetchedMavenDeps, package |
| satyrographos | src, package |
| kotlin-interactive-shell | fetchedMavenDeps, package |
| package-version-server | src, cargoDeps, package |
| perses | goModules, package |
| tests.haskell.cabalSdist.hercules-ci-cnix-store | src, package |
| davix | src, package |
| engelsystem | composerVendor, package |
| k3s_1_32 | goModules, package |
| linuxKernel.packages.linux_6_12.ecapture | goModules, package |
| wyoming-openwakeword | src, package |
| musicpod | pubcache, package |
| linuxKernel.packages.linux_5_15.jool | src, package |
| phpactor | composerVendor, package |
| flarum | composerVendor, package |
| ultrastar-manager | src, package |
| python312Packages.marqo | src, package |
| wordpressPackages.plugins.mailpoet | src, package |
| mkgmap | src, package |
| davs2 | src, package |
| yabridgectl | src, cargoDeps, package |
| linuxPackages_xanmod_stable.ecapture | goModules, package |
| php83Packages.psalm | composerVendor, package |
| protoc-gen-elixir | mixFodDeps, package |
| php82Packages.php-cs-fixer | composerVendor, package |
| firezone-server-domain | mixFodDeps, package |
| wordpressPackages.plugins.akismet | src, package |
| wordpressPackages.plugins.wp-swiper | src, package |
| next-ls | mixFodDeps, package |
| wordpressPackages.plugins.jetpack | src, package |
| python312Packages.cle | src, package |
| wordpressPackages.plugins.wp-mail-smtp | src, package |
| simulide_1_1_0 | src, package |
| paisa | goModules, package |
| localsend | pubcache, package |
| pdepend | composerVendor, package |
| signal-desktop | pnpmDeps, package |
| fishPlugins.plugin-git | src, package |
| jetbrains.idea-community | src, package |
| linuxPackages_xanmod_latest.ecapture | goModules, package |
| python312Packages.django | src, package |
| python312Packages.sat-tmp | src, package |
| wordpressPackages.plugins.add-widget-after-content | src, package |
| arch-install-scripts | src, package |
| wordpressPackages.plugins.opengraph | src, package |
| outfly | src, cargoDeps, package |
| haskellPackages.git-annex | src, package |
| wordpressPackages.plugins.hcaptcha-for-forms-and-more | src, package |
| wordpressPackages.plugins.cookie-notice | src, package |
| splix | src, package |
| wordpressPackages.plugins.simple-mastodon-verification | src, package |
| python313Packages.vbuild | src, package |
| xwinwrap | src, package |
| h2 | fetchedMavenDeps, package |
| ags | goModules, package |
| php83Packages.phive | composerVendor, package |
| beam27Packages.livebook | mixFodDeps, package |
| lemminx | fetchedMavenDeps, package |
| qarte | src, package |
| linuxKernel.packages.linux_xanmod_stable.jool | src, package |
| beam28Packages.livebook | mixFodDeps, package |
| php82Packages.grumphp | composerVendor, package |
| wordpressPackages.plugins.wp-fail2ban | src, package |
| proxypin | pubcache, package |
| wordpressPackages.plugins.wp-user-avatars | src, package |
| catnip-gtk4 | goModules, package |
| urlfinder | src, goModules, package |
| php82Packages.php-parallel-lint | composerVendor, package |
| octavePackages.geometry | src, package |
| linuxPackages_xanmod.jool | src, package |
| shadershark | src, package |
| linuxPackages.virtualbox | src, package |
| python313Packages.pymonctl | src, package |
| slipstream | fetchedMavenDeps, package |
| php82Packages.phpmd | composerVendor, package |
| convertall | pubcache, package |
| linuxKernel.packages.linux_6_12_hardened.jool | src, package |
| python312Packages.django_5_2 | src, package |
| ivpn-service | goModules, package |
| nwg-dock-hyprland | goModules, package |
| nagiosPlugins.check_mssql_health | src, package |
| linuxPackages_xanmod_stable.jool | src, package |
| davix-copy | src, package |
| gopeed | pubcache, package |
| python312Packages.vbuild | src, package |
| cryptomator | fetchedMavenDeps, package |
| jol | fetchedMavenDeps, package |
| wahay | goModules, package |
| vscode-extensions.rust-lang.rust-analyzer | src, package |
| yubioath-flutter | pubcache, package |
| psysh | composerVendor, package |
| xine-lib | src, package |
| pinchflat | mixFodDeps, package |
| jhentai | pubcache, package |
| ov | goModules, package |
| python313Packages.sat-tmp | src, package |
| php83Packages.grumphp | composerVendor, package |
| python312Packages.cython_0 | src, package |
| coyim | goModules, package |
| wordpressPackages.plugins.wp-change-email-sender | src, package |
| wordpressPackages.plugins.async-javascript | src, package |
| linuxKernel.packages.linux_6_18.ecapture | goModules, package |
| pied | pubcache, package |
| python312Packages.pymonctl | src, package |
| libfilezilla | src, package |
| cached-nix-shell | src, cargoDeps, package |
| eget | goModules, package |
| bisq2 | src, package |
| python313Packages.alabaster | src, package |
| phpPackages.phan | composerRepository, package |
| datadog-process-agent | goModules, package |
| python313Packages.django | src, package |
| dovecot-fts-flatcurve | src, package |
| apgdiff | fetchedMavenDeps, package |
| evolve-core | pubcache, package |
| vscode-extensions.Google.gemini-cli-vscode-ide-companion | src, package |
| mopidyPackages.mopidy-spotify | src, package |
| linuxKernel.packages.linux_xanmod.virtualbox | src, package |
| interstellar | pubcache, package |
| php83Packages.castor | composerVendor, package |
| firefly-iii-data-importer | composerRepository, package |
| wordpressPackages.plugins.gutenberg | src, package |
| rootbar | src, package |
| rpcemu | src, package |
| jetbrains.idea-oss | src, package |
| php84Packages.phpinsights | composerVendor, package |
| ecapture | goModules, package |
| kimai | composerVendor, package |
| dbus-test-runner | src, package |
| phpPackages.phpinsights | composerVendor, package |
| tcld | src, goModules, package |
| php84Packages.php-parallel-lint | composerVendor, package |
| wordpressPackages.plugins.surge | src, package |
| phpPackages.phpmd | composerVendor, package |
| ente-auth | pubcache, package |
| home-assistant-custom-components.versatile_thermostat | src, package |
| linuxPackages_latest.virtualbox | src, package |
| distrobuilder | goModules, package |
| openrefine | fetchedMavenDeps, package |
| tiny-rdm | goModules, package |
| wordpressPackages.plugins.hello-dolly | src, package |
| wordpressPackages.plugins.worker | src, package |
| laravel | composerVendor, package |
| wordpressPackages.plugins.antispam-bee | src, package |
| k3s_1_34 | goModules, package |
| linuxKernel.packages.linux_6_12_hardened.virtualbox | src, package |
| onyx | pubcache, package |
| tests.haskell.cabalSdist.localFromCabalSdist | src, package |
| wordpressPackages.plugins.login-lockdown | src, package |
| k3s_1_33 | goModules, package |
| gns3Packages.guiPreview | src, package |
| python312Packages.alabaster | src, package |
| jellyflix | pubcache, package |
| python312Packages.ruamel-yaml-clib | src, package |
| linuxKernel.packages.linux_6_18.virtualbox | src, package |
| python312Packages.miniaudio | src, package |
| vdhcoapp | npmDeps, package |
| imgproxy | goModules, package |
| msieve | src, package |
| geteduroam | goModules, package |
| blastem | src, package |
| clickup | src, package |
| firezone-server-web | mixFodDeps, package |
| gg-scm | goModules, package |
| cns11643-kai | src, package |
| python313Packages.marqo | src, package |
| python313Packages.miniaudio | src, package |
| linuxKernel.packages.linux_xanmod_latest.virtualbox | src, package |
| gocryptfs | goModules, package |
| trayscale | goModules, package |
| quark-goldleaf | fetchedMavenDeps, package |
| jetbrains.pycharm-oss | src, package |
| wordpressPackages.themes.twentytwentyfour | src, package |
| php83Packages.php-cs-fixer | composerVendor, package |
| python312Packages.nexusrpc | src, package |
| python313Packages.onnxruntime | src, package |
| nwg-bar | goModules, package |
| fluffychat | pubcache, package |
| poetryPlugins.poetry-plugin-poeblix | src, package |
| linuxKernel.packages.linux_xanmod.jool | src, package |
| wordpressPackages.themes.twentytwentytwo | src, package |
| forge-mtg | fetchedMavenDeps, package |
| i3status-rust | src, cargoDeps, package |
| vscode-extensions.vscode-icons-team.vscode-icons | src, package |
| phpPackages.phive | composerVendor, package |
| gephi | fetchedMavenDeps, package |
| linuxKernel.packages.linux_6_12.virtualbox | src, package |
| linuxKernel.packages.linux_zen.ecapture | goModules, package |
| qtspim | src, package |
| vinegar | goModules, package |
| tclPackages.tkimg | src, package |
| gui-for-singbox | goModules, package |
| chatmcp | pubcache, package |
| linuxKernel.packages.linux_xanmod_stable.virtualbox | src, package |
| phpPackages.phpstan | composerVendor, package |
| xspim | src, package |
| phpPackages.grumphp | composerVendor, package |
| global-platform-pro | fetchedMavenDeps, package |
| wordpressPackages.themes.twentytwenty | src, package |
| jugglinglab | fetchedMavenDeps, package |
| incus-lts | goModules, package |
| srm | src, package |
| mathemagix | src, package |
| python312Packages.spacy-lookups-data | src, package |
| linuxKernel.packages.linux_6_6.jool | src, package |
| python312Packages.onnxruntime | src, package |
| php82Packages.phan | composerRepository, package |
| windsend | pubcache, package |
| chatzone-desktop | src, package |
| firmware-updater | pubcache, package |
| dcs | goModules, package |
| commafeed | fetchedMavenDeps, package |
| php82Packages.composer | composerVendor, package |
| justbuild | src, package |
| php83Packages.composer | composerVendor, package |
| buildpack | src, goModules, package |
| python313Packages.ewmhlib | src, package |
| kazumi | pubcache, package |
| phpPackages.composer | composerVendor, package |
| linuxKernel.packages.linux_xanmod_latest.jool | src, package |
| pdfsam-basic | fetchedMavenDeps, package |
| fishPlugins.spark | src, package |
| git-ftp | src, package |
| pixelfed | composerVendor, package |
| multiplex | goModules, package |
| nginx-doc | src, package |
| php84Packages.castor | composerVendor, package |
| python313Packages.urwid-satext | src, package |
| python312Packages.foundationdb | src, package |
| conduktor-ctl | src, goModules, package |
| wordpressPackages.themes.twentytwentyfive | src, package |
| apbs | src, package |
| acme | src, package |
| jetbrains.idea-community-src | src, package |
| prometheus-consul-exporter | src, goModules, package |
| baikal | composerVendor, package |
| linuxKernel.packages.linux_6_12_hardened.ecapture | goModules, package |
| python313Packages.cle | src, package |
| firezone-server | mixFodDeps, package |
| rustdesk-flutter | pubcache, package |
| appdaemon | src, package |
| linuxKernel.packages.linux_hardened.ecapture | goModules, package |
| phpPackages.castor | composerVendor, package |
| threema-desktop | src, npmDeps, package |
| php84Packages.phpstan | composerVendor, package |
| nix-fast-build | src, package |
| prometheus-sabnzbd-exporter | src, package |
| simulide | src, package |
| prometheus-unbound-exporter | src, goModules, package |
| mopidy-spotify | src, package |
| linuxKernel.packages.linux_xanmod_latest.ecapture | goModules, package |
| php82Packages.phpinsights | composerVendor, package |
| gns3-server | src, package |
| bytecode-viewer | fetchedMavenDeps, package |
| php84Packages.grumphp | composerVendor, package |
| php83Packages.php-parallel-lint | composerVendor, package |
| safe-rm | src, cargoDeps, package |
| nagiosPlugins.check_nwc_health | src, package |
| wordpressPackages.languages.ru_RU | src, package |
| wordpressPackages.plugins.wp-import-export-lite | src, package |
| wordpressPackages.plugins.co-authors-plus | src, package |
| spot | src, cargoDeps, package |
| skyscraper | src, package |
| gns3Packages.serverPreview | src, package |
| indicator-application-gtk3 | src, package |
| simple-live-app | pubcache, package |
| flclash | pubcache, package |
| python313Packages.home-assistant-chip-clusters | src, package |
| python313Packages.pyparser | src, package |
| php82Packages.castor | composerVendor, package |
| wordpressPackages.plugins.wp-fail2ban-addon-contact-form-7 | src, package |
| linuxPackages_xanmod.virtualbox | src, package |
| gui-for-clash | goModules, package |
| linuxKernel.packages.linux_zen.virtualbox | src, package |
| drupal | composerVendor, package |
| intiface-central | pubcache, package |
| nwg-menu | goModules, package |
| python313Packages.django_5_2 | src, package |
| python313Packages.spacy-lookups-data | src, package |
| nwg-look | goModules, package |
| php83Packages.phpinsights | composerVendor, package |
| gns3Packages.serverStable | src, package |
| python313Packages.openvino | src, package |
| sly | pubcache, package |
| filius | fetchedMavenDeps, package |
| interlock | goModules, package |
| datadog-agent | goModules, package |
| jetbrains.pycharm-community | src, package |
| mpris-timer | goModules, package |
| phpdocumentor | composerVendor, package |
| simulide_1_0_0 | src, package |
| python312Packages.urwid-satext | src, package |
| sparrow | src, package |
| bat-extras.batdiff | src, package |
| venera | pubcache, package |
| wordpressPackages.plugins.wp-fastest-cache | src, package |
| wyoming-faster-whisper | src, package |
| sonic-pi | mixFodDeps, package |
| deployer | composerVendor, package |
| libloot | src, package |
| wordpressPackages.languages.ro_RO | src, package |
| grocy | composerVendor, package |
| linuxPackages.jool | src, package |
| wordpressPackages.themes.twentytwentythree | src, package |
| bloodhound-ce | goModules, package |
| sportstracker | fetchedMavenDeps, package |
| timezonemap | src, package |
| megabasterd | fetchedMavenDeps, package |
| dgoss | src, package |
| python312Packages.django_5 | src, package |
| cratedb | fetchedMavenDeps, package |
| jetbrains.pycharm-community-src | src, package |
| phpPackages.php-parallel-lint | composerVendor, package |
| joularjx | fetchedMavenDeps, package |
| linuxKernel.packages.linux_6_6.ecapture | goModules, package |
| python313Packages.foundationdb | src, package |
| satisfactorymodmanager | goModules, package |
| sideswap | pubcache, package |
| mariadb-connector-java | fetchedMavenDeps, package |
| xflr5 | src, package |
| linuxPackages_lqx.virtualbox | src, package |
| python312Packages.pyparser | src, package |
| wordpressPackages.plugins.merge-minify-refresh | src, package |
| plant-it-frontend | pubcache, package |
| xlife | src, package |
| picocrypt | goModules, package |
| linuxKernel.packages.linux_6_12.jool | src, package |
| linuxPackages_latest.jool | src, package |
| yq-go | goModules, package |
| moc | src, package |
| xavs2 | src, package |
| movim | composerVendor, package |
| docker-sbom | goModules, package |
| ktfmt | fetchedMavenDeps, package |
| python312Packages.django_4 | src, package |
| wordpressPackages.themes.twentynineteen | src, package |
| pretix | src, npmDeps, package |
| ctags | src, package |
| orthanc | src, package |
| python313Packages.nexusrpc | src, package |
| gns3Packages.guiStable | src, package |
| yggdrasil-jumper | src, cargoDeps, package |
| firefly-iii | composerVendor, package |
| php82Packages.psalm | composerVendor, package |
| aws-shell | src, package |
| wordpressPackages.plugins.wp-statistics | src, package |
| siyuan | goModules, package |
| vscode-extensions.ms-vscode.js-debug-companion | src, package |
| wordpressPackages.plugins.code-syntax-block | src, package |
| jsign | fetchedMavenDeps, package |
| python313Packages.hatch-jupyter-builder | src, package |
| python313Packages.pywinbox | src, package |
| yabridge | src, package |
| fop | fetchedMavenDeps, package |
| jmc2obj | fetchedMavenDeps, package |
| mvnd | fetchedMavenDeps, package |
| sbclPackages.cl-liballegro-nuklear | src, package |
| xc3sprog | src, package |
| nwg-drawer | goModules, package |
| wordpressPackages.plugins.breeze | src, package |
| sc68 | src, package |
| bat-extras.batgrep | src, package |
| s3proxy | fetchedMavenDeps, package |
| codd | src, package |
| linuxKernel.packages.linux_6_1.jool | src, package |
| nodePackages_latest.npm-check-updates | src, npmDeps, package |
| sonarlint-ls | fetchedMavenDeps, package |
| cwtch-ui | pubcache, package |
| keybase | goModules, package |
| bookstack | composerVendor, package |
| bat-extras.prettybat | src, package |
| tts-mod-vault | pubcache, package |
| phpPackages.php-cs-fixer | composerVendor, package |
| enblend-enfuse | src, package |
| linuxPackages_xanmod_latest.jool | src, package |
| ollama-rocm | goModules, package |
| pretty-php | composerVendor, package |
| wordpressPackages.languages.fr_FR | src, package |
| bat-extras.batwatch | src, package |
| cryptomator-cli | fetchedMavenDeps, package |
| jool-cli | src, package |
| roave-backward-compatibility-check | composerVendor, package |
| beam27Packages.ex_doc | mixFodDeps, package |
| obs-studio-plugins.obs-advanced-masks | src, package |
| flet-client-flutter | pubcache, package |
| bat-extras.batpipe | src, package |
| linuxKernel.packages.linux_zen.jool | src, package |
| wordpressPackages.plugins.webp-express | src, package |
| ns-usbloader | fetchedMavenDeps, package |
| linuxPackages_zen.jool | src, package |
| wordpressPackages.plugins.tc-custom-javascript | src, package |
| sqlline | fetchedMavenDeps, package |
| linuxKernel.packages.linux_5_15.virtualbox | src, package |
| onedriver | goModules, package |
| lixPackageSets.lix_2_93.nix-fast-build | src, package |
| incus | goModules, package |
| php83Packages.phpstan | composerVendor, package |
| python312Packages.ewmhlib | src, package |
| prometheus-imap-mailstat-exporter | src, goModules, package |
| python312Packages.pywinbox | src, package |
| python312Packages.pykakasi | src, package |
| linuxKernel.packages.linux_6_18.jool | src, package |
| nodeinfo | src, goModules, package |
