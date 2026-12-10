From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.71 -> 2.4.72
Date: Thu, 10 Dec 2026 12:42:22 +0000
Message-ID: <600193.c7586386425@nixpkgs.nixlore.dev>
In-Reply-To: <600193@nixpkgs.nixlore.dev>
References: <600193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600193#issuecomment-7586386425
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600193 --tests`
Commit: `cbb5993ee4c3aa9931035fb99265ec8990e5217c`

---
### `x86_64-linux`

  ✅ 10 tests built:

- apacheHttpd.tests.cross (apacheHttpdPackages.apacheHttpd.tests.cross, apacheHttpdPackages_2_4.apacheHttpd.tests.cross, apacheHttpd_2_4.tests.cross)
- apacheHttpd.tests.php (apacheHttpdPackages.apacheHttpd.tests.php, apacheHttpdPackages_2_4.apacheHttpd.tests.php, apacheHttpd_2_4.tests.php)
- apacheHttpd.tests.proxy (apacheHttpdPackages.apacheHttpd.tests.proxy, apacheHttpdPackages_2_4.apacheHttpd.tests.proxy, apacheHttpd_2_4.tests.proxy)
- apacheHttpd.tests.acme-integration (apacheHttpdPackages.apacheHttpd.tests.acme-integration, apacheHttpdPackages_2_4.apacheHttpd.tests.acme-integration, apacheHttpd_2_4.tests.acme-integration)
- perlPackages.mod_perl2.tests (perl5Packages.mod_perl2.tests)
- apacheHttpdPackages.subversion.tests.svnserve (apacheHttpdPackages_2_4.subversion.tests.svnserve)
- gnome-terminal.tests.test
- gnomeExtensions.desktop-icons-ng-ding.tests.gnome-extensions (gnomeExtensions.gtk4-desktop-icons-ng-ding.tests.gnome-extensions)
- phosh.tests.phosh (phosh-mobile-settings.tests.phosh)
- phrog.tests.phrog

  ✅ 60 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- collision
- dropbox-cli
- file-roller
- gnome-control-center
- gnome-terminal
- code-nautilus
- gnome-user-share
- gnomeExtensions.desktop-icons-ng-ding
- eiciel
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- insync-nautilus
- mate-user-share
- modsecurity_standalone
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- neko
- nemo-fileroller
- nemo-seahorse
- pantheon.file-roller-contract
- mapcache
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- papers
- phosh-mobile-settings
- phosh
- phrog
- sushi
