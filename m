From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyinotify: migrate to pyproject
Date: Tue, 04 Aug 2026 12:04:49 +0000
Message-ID: <548949.c5178743429@nixpkgs.nixlore.dev>
In-Reply-To: <548949@nixpkgs.nixlore.dev>
References: <548949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548949#issuecomment-5178743429
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548949`
Commit: [`c642f3f06ab4d09cc572081b4dc43661e8e14629`](https://github.com/NixOS/nixpkgs/commit/c642f3f06ab4d09cc572081b4dc43661e8e14629) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c642f3f06ab4d09cc572081b4dc43661e8e14629..pull/548949/head))
Merge: [`2e003a2b8b00d4a19edeba9a4f4b55076760ad95`](https://github.com/NixOS/nixpkgs/commit/2e003a2b8b00d4a19edeba9a4f4b55076760ad95)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30906288589/attempts/1

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- openstackclient-full
- python313Packages.python-aodhclient
- python313Packages.sphinx-gallery
- python314Packages.python-aodhclient
- python314Packages.sphinx-gallery
- sphinx-gallery
- xpraWithNvenc

  :white_check_mark: 67 packages built:

- adl
- auto-cpufreq
- autokey
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- doit
- eyewitness
- fail2ban
- isisdl
- jupyterlite
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- opensnitch-ui
- python313Packages.doit
- python313Packages.doit-py
- python313Packages.jupyterlite-core
- python313Packages.jupyterlite-sphinx
- python313Packages.nikola
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.otcextensions
- python313Packages.pydevtool
- python313Packages.pyinotify
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-troveclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.tabcmd
- python313Packages.tempest
- python314Packages.doit
- python314Packages.doit-py
- python314Packages.jupyterlite-core
- python314Packages.jupyterlite-sphinx
- python314Packages.nikola
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.otcextensions
- python314Packages.pydevtool
- python314Packages.pyinotify
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-troveclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.tabcmd
- python314Packages.tempest
- themechanger
- trackma
- trackma-curses
- trackma-gtk
- trackma-qt
- troveclient
- tuned
- ulauncher
- x11docker
- xpra
- zunclient

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- openstackclient-full
- python313Packages.python-aodhclient
- python313Packages.sphinx-gallery
- python314Packages.python-aodhclient
- python314Packages.sphinx-gallery
- sphinx-gallery
- xpraWithNvenc

  :white_check_mark: 67 packages built:

- adl
- auto-cpufreq
- autokey
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- doit
- eyewitness
- fail2ban
- isisdl
- jupyterlite
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- opensnitch-ui
- python313Packages.doit
- python313Packages.doit-py
- python313Packages.jupyterlite-core
- python313Packages.jupyterlite-sphinx
- python313Packages.nikola
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.otcextensions
- python313Packages.pydevtool
- python313Packages.pyinotify
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-troveclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.tabcmd
- python313Packages.tempest
- python314Packages.doit
- python314Packages.doit-py
- python314Packages.jupyterlite-core
- python314Packages.jupyterlite-sphinx
- python314Packages.nikola
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.otcextensions
- python314Packages.pydevtool
- python314Packages.pyinotify
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-troveclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.tabcmd
- python314Packages.tempest
- themechanger
- trackma
- trackma-curses
- trackma-gtk
- trackma-qt
- troveclient
- tuned
- ulauncher
- x11docker
- xpra
- zunclient
