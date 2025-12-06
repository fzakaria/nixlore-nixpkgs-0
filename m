From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdflib: 7.2.1 -> 7.4.0
Date: Sat, 06 Dec 2025 21:29:12 +0000
Message-ID: <456315.c3621180936@nixpkgs.nixlore.dev>
In-Reply-To: <456315@nixpkgs.nixlore.dev>
References: <456315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456315#issuecomment-3621180936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456315`
Commit: `696fba5cba1c6d0f82f5dee2d30fcc9f437c9d33`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 148 packages failed to build:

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
- cwltool
- cwltool.dist
- diodon
- ingen
- libayatana-common
- lmms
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

python312Packages.rdflib
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/b62wiw1d6408mvhw3wgn1saxvr8cd6p3-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/with-fuseki.sh&quot;
Running phase: patchPhase
applying patch /nix/store/i4jngib0x2xji01jy9rn8avazs5f9npc-0ab817f86b5733c9a3b4ede7ef065b8d79e53fc5.diff
patching file test/test_sparql/test_translate_algebra.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/test_sparql/test_translate_algebra.py.rej</pre>

python313Packages.rdflib
<pre>Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/b62wiw1d6408mvhw3wgn1saxvr8cd6p3-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/with-fuseki.sh&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/i4jngib0x2xji01jy9rn8avazs5f9npc-0ab817f86b5733c9a3b4ede7ef065b8d79e53fc5.diff
patching file test/test_sparql/test_translate_algebra.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/test_sparql/test_translate_algebra.py.rej</pre>
