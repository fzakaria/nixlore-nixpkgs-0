From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tray icon context menu of Qt 5 apps on KDE
Date: Thu, 19 Mar 2026 12:11:12 +0000
Message-ID: <501275.c4089691221@nixpkgs.nixlore.dev>
In-Reply-To: <501275@nixpkgs.nixlore.dev>
References: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275#issuecomment-4089691221
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501275`
Commit: `808bb945f0c8cd82f097423cebed5adf6f21b150`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools
- semantik

  :x: 2 packages failed to build:

- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdesvn

  :white_check_mark: 159 packages built:

- bcompare
- calligraplan
- darkly-qt5
- e-search
- easyeffects
- easyeffects.debug
- fancontrol-gui
- gnomeExtensions.easyeffects-preset-selector
- haruna
- k4dirstat
- kaffeine
- kara
- kde-rounded-corners
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.breeze-gtk.debug
- kdePackages.breeze-gtk.dev
- kdePackages.breeze-gtk.devtools
- kdePackages.breeze.debug
- kdePackages.breeze.dev
- kdePackages.breeze.qt5
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.kio-extras-kf5
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.oxygen
- kdePackages.oxygen.debug
- kdePackages.oxygen.dev
- kdePackages.oxygen.qt5
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-integration
- kdePackages.plasma-integration.debug
- kdePackages.plasma-integration.dev
- kdePackages.plasma-integration.qt5
- kdePackages.plasma-login-manager
- kdePackages.plasma-login-manager.debug
- kdePackages.plasma-login-manager.dev
- kdePackages.plasma-login-manager.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-setup
- kdePackages.plasma-setup.debug
- kdePackages.plasma-setup.dev
- kdePackages.plasma-setup.devtools
- kdePackages.plasma-welcome
- kdePackages.plasma-welcome.debug
- kdePackages.plasma-welcome.dev
- kdePackages.plasma-welcome.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- kgraphviewer
- kio-fuse
- krita
- krita-plugin-gmic
- krita-unwrapped
- kronometer
- ksmoothdock
- kup
- kwalletcli
- labplot
- libsForQt5.frameworkintegration (plasma5Packages.frameworkintegration)
- libsForQt5.frameworkintegration.bin (plasma5Packages.frameworkintegration.bin)
- libsForQt5.frameworkintegration.dev (plasma5Packages.frameworkintegration.dev)
- libsForQt5.kactivities (plasma5Packages.kactivities)
- libsForQt5.kactivities-stats (plasma5Packages.kactivities-stats)
- libsForQt5.kactivities-stats.dev (plasma5Packages.kactivities-stats.dev)
- libsForQt5.kactivities.bin (plasma5Packages.kactivities.bin)
- libsForQt5.kactivities.dev (plasma5Packages.kactivities.dev)
- libsForQt5.kcmutils (plasma5Packages.kcmutils)
- libsForQt5.kcmutils.dev (plasma5Packages.kcmutils.dev)
- libsForQt5.kdeclarative (plasma5Packages.kdeclarative)
- libsForQt5.kdeclarative.bin (plasma5Packages.kdeclarative.bin)
- libsForQt5.kdeclarative.dev (plasma5Packages.kdeclarative.dev)
- libsForQt5.kdelibs4support (plasma5Packages.kdelibs4support)
- libsForQt5.kdelibs4support.dev (plasma5Packages.kdelibs4support.dev)
- libsForQt5.kdesignerplugin (plasma5Packages.kdesignerplugin)
- libsForQt5.kdesignerplugin.bin (plasma5Packages.kdesignerplugin.bin)
- libsForQt5.kdesignerplugin.dev (plasma5Packages.kdesignerplugin.dev)
- libsForQt5.kinit (plasma5Packages.kinit)
- libsForQt5.kinit.dev (plasma5Packages.kinit.dev)
- libsForQt5.kio (plasma5Packages.kio)
- libsForQt5.kio.debug (plasma5Packages.kio.debug)
- libsForQt5.kio.dev (plasma5Packages.kio.dev)
- libsForQt5.knewstuff (plasma5Packages.knewstuff)
- libsForQt5.knewstuff.bin (plasma5Packages.knewstuff.bin)
- libsForQt5.knewstuff.dev (plasma5Packages.knewstuff.dev)
- libsForQt5.knotifications (plasma5Packages.knotifications)
- libsForQt5.knotifications.bin (plasma5Packages.knotifications.bin)
- libsForQt5.knotifications.dev (plasma5Packages.knotifications.dev)
- libsForQt5.knotifyconfig (plasma5Packages.knotifyconfig)
- libsForQt5.knotifyconfig.dev (plasma5Packages.knotifyconfig.dev)
- libsForQt5.kparts (plasma5Packages.kparts)
- libsForQt5.kparts.bin (plasma5Packages.kparts.bin)
- libsForQt5.kparts.dev (plasma5Packages.kparts.dev)
- libsForQt5.kwallet (plasma5Packages.kwallet)
- libsForQt5.kwallet.bin (plasma5Packages.kwallet.bin)
- libsForQt5.kwallet.dev (plasma5Packages.kwallet.dev)
- libsForQt5.libdbusmenu (plasma5Packages.libdbusmenu)
- libsForQt5.maui-core (plasma5Packages.maui-core)
- libsForQt5.plasma-framework (plasma5Packages.plasma-framework)
- libsForQt5.plasma-framework.bin (plasma5Packages.plasma-framework.bin)
- libsForQt5.plasma-framework.dev (plasma5Packages.plasma-framework.dev)
- libsForQt5.qtcurve (plasma5Packages.qtcurve)
- maia-icon-theme
- massif-visualizer
- nordic
- nordic.sddm
- okteta
- okteta.dev
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- playbar2
- polonium
- quassel
- quasselClient
- rsibreak
- subtitlecomposer
- utterly-nord-plasma

---

Error logs: `x86_64-linux`

kdePackages.sierra-breeze-enhanced
<pre>  Target &quot;kcm_sierrabreezeenhanceddecoration&quot; links to:

    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

kdesvn
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:22 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
