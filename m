From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.10 -> 9.20.11
Date: Tue, 22 Jul 2025 19:40:13 +0000
Message-ID: <425877.r3044631126@nixpkgs.nixlore.dev>
In-Reply-To: <425877@nixpkgs.nixlore.dev>
References: <425877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425877#pullrequestreview-3044631126
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review is happy on Linux x86_64, tests succeed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425877`
Commit: `931a28c229aae432b26c3b5fe06c763ba1d8d8c3`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 61 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dig (bind.dnsutils, dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man, dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- blueberry
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dwm-status
- freeipa
- gnome-nettool
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- lightdm-slick-greeter
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nagiosPlugins.check_wmi_plus
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nmapsi4
- pihole
- pihole-web
- pix
- python312Packages.python-xapp
- python313Packages.python-xapp
- sssd
- sticky
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
