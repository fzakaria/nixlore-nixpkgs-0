From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.65 -> 2.4.66
Date: Fri, 05 Dec 2025 14:03:03 +0000
Message-ID: <467875.c3617054255@nixpkgs.nixlore.dev>
In-Reply-To: <467875@nixpkgs.nixlore.dev>
References: <467875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467875#issuecomment-3617054255
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review revealss 3 build failures
```
--------- Report for 'x86_64-linux' ---------
12 packages marked as broken and skipped:
haxe haxePackages.format haxePackages.heaps haxePackages.hlopenal haxePackages.hlsdl haxePackages.hxcpp haxePackages.hxcs haxePackages.hxjava haxePackages.hxnodejs_4 haxe_4_1 haxe_4_3 hxcpp

3 packages failed to build:
apacheHttpdPackages.mod_python perl538Packages.libapreq2 perlPackages.libapreq2

75 packages built:
apacheHttpd apacheHttpd.dev apacheHttpd.doc apacheHttpd.man apacheHttpdPackages.mod_auth_mellon apacheHttpdPackages.mod_ca apacheHttpdPackages.mod_crl apacheHttpdPackages.mod_cspnonce apacheHttpdPackages.mod_csr apacheHttpdPackages.mod_dnssd apacheHttpdPackages.mod_fastcgi apacheHttpdPackages.mod_itk apacheHttpdPackages.mod_jk apacheHttpdPackages.mod_mbtiles apacheHttpdPackages.mod_ocsp apacheHttpdPackages.mod_perl apacheHttpdPackages.mod_pkcs12 apacheHttpdPackages.mod_scep apacheHttpdPackages.mod_spkac apacheHttpdPackages.mod_tile apacheHttpdPackages.mod_timestamp apacheHttpdPackages.mod_wsgi3 apacheHttpdPackages.subversion apacheHttpdPackages.subversion.dev apacheHttpdPackages.subversion.man budgie-control-center budgie-control-center.debug cinnamon-gsettings-overrides code-nautilus collision dropbox-cli dropbox-cli.nautilusExtension eiciel eiciel.nautilusExtension file-roller gnome-control-center gnome-control-center.debug gnome-terminal gnome-user-share gnomeExtensions.gtk4-desktop-icons-ng-ding haxe_4_0 insync-nautilus mapcache mate.mate-user-share modsecurity_standalone modsecurity_standalone.nginx nautilus nautilus-open-any-terminal nautilus-open-any-terminal.dist nautilus-open-in-blackbox nautilus-python nautilus-python.dev nautilus-python.devdoc nautilus-python.doc nautilus.dev nautilus.devdoc neko nemo-fileroller nemo-with-extensions pantheon.file-roller-contract papers papers.dev papers.devdoc perl538Packages.GoferTransporthttp perl538Packages.GoferTransporthttp.devdoc perl538Packages.mod_perl2 perl538Packages.mod_perl2.devdoc perlPackages.GoferTransporthttp perlPackages.GoferTransporthttp.devdoc perlPackages.mod_perl2 perlPackages.mod_perl2.devdoc phosh phosh-mobile-settings themechanger xsecurelock

```
