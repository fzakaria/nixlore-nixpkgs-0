From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rdflib: unbreak, update
Date: Wed, 22 Oct 2025 02:50:43 +0000
Message-ID: <454260.c3430295356@nixpkgs.nixlore.dev>
In-Reply-To: <454260@nixpkgs.nixlore.dev>
References: <454260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454260#issuecomment-3430295356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454260`
Commit: `263ec6ca014b22b197337b0192e13827df5f5c83`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 3 packages failed to build:

- cwltool
- cwltool.dist
- lmms

  :white_check_mark: 145 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- carla
- changedetection-io
- changedetection-io.dist
- checkov
- checkov.dist
- diodon
- ingen
- libayatana-common
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- mealie
- mealie.dist
- pantheon-tweaks
- pantheon.elementary-files
- pantheon.elementary-files.dev
- pantheon.elementary-greeter
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pylode
- pylode.dist
- python312Packages.arelle
- python312Packages.arelle-headless
- python312Packages.arelle-headless.dist
- python312Packages.arelle-headless.doc
- python312Packages.arelle.dist
- python312Packages.arelle.doc
- python312Packages.cwl-upgrader
- python312Packages.cwl-upgrader.dist
- python312Packages.cwl-utils
- python312Packages.cwl-utils.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.extruct
- python312Packages.extruct.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.prov
- python312Packages.prov.dist
- python312Packages.pyrdfa3
- python312Packages.pyrdfa3.dist
- python312Packages.rdflib
- python312Packages.rdflib.dist
- python312Packages.recipe-scrapers
- python312Packages.recipe-scrapers.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.schema-salad
- python312Packages.schema-salad.dist
- python312Packages.spdx-tools
- python312Packages.spdx-tools.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.zeitgeist (python312Packages.zeitgeist.dev, python312Packages.zeitgeist.lib, python312Packages.zeitgeist.man, python312Packages.zeitgeist.py)
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.extruct
- python313Packages.extruct.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.prov
- python313Packages.prov.dist
- python313Packages.pyrdfa3
- python313Packages.pyrdfa3.dist
- python313Packages.rdflib
- python313Packages.rdflib.dist
- python313Packages.recipe-scrapers
- python313Packages.recipe-scrapers.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- zeitgeist.py (python313Packages.zeitgeist)
- strictdoc
- strictdoc.dist
- synapse
- tandoor-recipes
- zeitgeist
- zeitgeist.dev
- zeitgeist.lib
- zeitgeist.man
- zrythm

---

Error logs: `x86_64-linux`

cwltool
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 3.1.20250110105449
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	setuptools_scm&lt;9,&gt;=8.0.4
	setuptools_scm[toml]&lt;9,&gt;=8.0.4</pre>

lmms
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/bjpbcr1hlqp0xxcz465a0idbh6mw9jwz-lmms-carla-export.patch
patching file plugins/carlabase/carla.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/share/doc/lmms -DCMAKE_INSTALL_INFODIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/428dr6k9827al4pcdlivhmmnbxx72wis-lmms-1.2.2 -DWANT_QT5=ON
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
