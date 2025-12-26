From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.blessed:1.21.0 -> 1.25-unstable-2025-12-05
Date: Fri, 26 Dec 2025 15:26:03 +0000
Message-ID: <473814.c3693012538@nixpkgs.nixlore.dev>
In-Reply-To: <473814@nixpkgs.nixlore.dev>
References: <473814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473814#issuecomment-3693012538
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473814`
Commit: [`3f7118e216ce159a6615836a5b3237cbb1adb5b7`](https://github.com/NixOS/nixpkgs/commit/3f7118e216ce159a6615836a5b3237cbb1adb5b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f7118e216ce159a6615836a5b3237cbb1adb5b7..pull/473814/head))
Merge: [`e9d3c705000a8189c258dde65111ce68e478fbd2`](https://github.com/NixOS/nixpkgs/commit/e9d3c705000a8189c258dde65111ce68e478fbd2)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20524572783

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 85 packages failed to build:

- instawow
- instawow.dist
- netbox (netbox_4_4)
- pacu
- pacu.dist
- python313Packages.aioboto3
- python313Packages.aioboto3.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist
- python313Packages.chalice
- python313Packages.chalice.dist
- python313Packages.karton-asciimagic
- python313Packages.karton-asciimagic.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-core
- python313Packages.karton-core.dist
- python313Packages.karton-dashboard
- python313Packages.karton-dashboard.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- python314Packages.chalice
- python314Packages.chalice.dist
- python314Packages.django-q2
- python314Packages.django-q2.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.open-interpreter
- python314Packages.open-interpreter.dist
- python314Packages.osxphotos
- python314Packages.osxphotos.dist
- python314Packages.strawberry-django
- python314Packages.strawberry-django.dist
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql.dist

  :white_check_mark: 86 packages built:

- amoco
- amoco.dist
- apkg
- apkg.dist
- awsebcli
- awsebcli.dist
- cbeams
- cbeams.dist
- cursewords
- cursewords.dist
- miniplayer
- miniplayer.dist
- mov-cli
- mov-cli.dist
- myfitnesspal (python313Packages.myfitnesspal)
- myfitnesspal.dist (python313Packages.myfitnesspal.dist)
- nsz (python313Packages.nsz)
- nsz.dist (python313Packages.nsz.dist)
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- pg_activity
- pg_activity.dist
- pixcat (python313Packages.pixcat)
- pixcat.dist (python313Packages.pixcat.dist)
- python313Packages.blessed
- python313Packages.blessed.dist
- python313Packages.bpython
- python313Packages.bpython.dist
- python313Packages.curtsies
- python313Packages.curtsies.dist
- python313Packages.dashing
- python313Packages.dashing.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.enlighten
- python313Packages.enlighten.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.inquirer
- python313Packages.inquirer.dist
- python313Packages.inquirer3
- python313Packages.inquirer3.dist
- python313Packages.invocations
- python313Packages.invocations.dist
- python313Packages.objexplore
- python313Packages.objexplore.dist
- python313Packages.pymobiledevice3
- python313Packages.pymobiledevice3.dist
- python313Packages.toggl-cli
- python313Packages.toggl-cli.dist
- translatepy (python313Packages.translatepy)
- translatepy.dist (python313Packages.translatepy.dist)
- python314Packages.blessed
- python314Packages.blessed.dist
- python314Packages.bpython
- python314Packages.bpython.dist
- python314Packages.curtsies
- python314Packages.curtsies.dist
- python314Packages.dashing
- python314Packages.dashing.dist
- python314Packages.enlighten
- python314Packages.enlighten.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.inquirer
- python314Packages.inquirer.dist
- python314Packages.inquirer3
- python314Packages.inquirer3.dist
- python314Packages.invocations
- python314Packages.invocations.dist
- python314Packages.myfitnesspal
- python314Packages.myfitnesspal.dist
- python314Packages.nsz
- python314Packages.nsz.dist
- python314Packages.objexplore
- python314Packages.objexplore.dist
- python314Packages.pixcat
- python314Packages.pixcat.dist
- python314Packages.pymobiledevice3
- python314Packages.pymobiledevice3.dist
- python314Packages.toggl-cli
- python314Packages.toggl-cli.dist
- python314Packages.translatepy
- python314Packages.translatepy.dist
- seagoat
- seagoat.dist

---

Error logs: `x86_64-linux`

python313Packages.chalice
<pre>Traceback (most recent call last):
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/logging/__init__.py&quot;, line 1154, in emit
    stream.write(msg + self.terminator)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
ValueError: I/O operation on closed file.
Call stack:
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/threading.py&quot;, line 1015, in _bootstrap
    self._bootstrap_inner()
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/threading.py&quot;, line 1044, in _bootstrap_inner
    self.run()
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/threading.py&quot;, line 995, in run
    self._target(*self._args, **self._kwargs)
  File &quot;/build/source/chalice/cli/filewatch/stat.py&quot;, line 51, in poll_for_changes_until_shutdown
    self._single_pass_poll(root_dir, callback)
  File &quot;/build/source/chalice/cli/filewatch/stat.py&quot;, line 65, in _single_pass_poll
    if self._is_changed_file(path, new_mtimes):
  File &quot;/build/source/chalice/cli/filewatch/stat.py&quot;, line 79, in _is_changed_file
    LOGGER.debug(&quot;File added: %s, triggering restart.&quot;, path)
Message: &#x27;File added: %s, triggering restart.&#x27;
Arguments: (&#x27;/build/pytest-of-nixbld/pytest-0/test_can_reload_when_subdir_fi1/subdir/foo.txt&#x27;,)</pre>

python313Packages.osxphotos
<pre>  File &quot;/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py&quot;, line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/gx4vpfwx6djk15h6ki9raxlxkc7c1rba-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File &quot;/nix/store/gx4vpfwx6djk15h6ki9raxlxkc7c1rba-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gx4vpfwx6djk15h6ki9raxlxkc7c1rba-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gx4vpfwx6djk15h6ki9raxlxkc7c1rba-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py&quot;, line 552, in contains
    normalized_item = _coerce_version(item)
  File &quot;/nix/store/gx4vpfwx6djk15h6ki9raxlxkc7c1rba-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py&quot;, line 28, in _coerce_version
    version = Version(version)
  File &quot;/nix/store/gx4vpfwx6djk15h6ki9raxlxkc7c1rba-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;6.11.0-1018-azure&#x27;</pre>

python314Packages.chalice
<pre>Traceback (most recent call last):
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/logging/__init__.py&quot;, line 1154, in emit
    stream.write(msg + self.terminator)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
ValueError: I/O operation on closed file.
Call stack:
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/threading.py&quot;, line 1044, in _bootstrap
    self._bootstrap_inner()
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/threading.py&quot;, line 1082, in _bootstrap_inner
    self._context.run(self.run)
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/threading.py&quot;, line 1024, in run
    self._target(*self._args, **self._kwargs)
  File &quot;/build/source/chalice/cli/filewatch/stat.py&quot;, line 51, in poll_for_changes_until_shutdown
    self._single_pass_poll(root_dir, callback)
  File &quot;/build/source/chalice/cli/filewatch/stat.py&quot;, line 65, in _single_pass_poll
    if self._is_changed_file(path, new_mtimes):
  File &quot;/build/source/chalice/cli/filewatch/stat.py&quot;, line 79, in _is_changed_file
    LOGGER.debug(&quot;File added: %s, triggering restart.&quot;, path)
Message: &#x27;File added: %s, triggering restart.&#x27;
Arguments: (&#x27;/build/pytest-of-nixbld/pytest-0/test_can_reload_when_subdir_fi1/subdir/foo.txt&#x27;,)</pre>

python314Packages.osxphotos
<pre>  File &quot;/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py&quot;, line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/b0z5vgmamp4p79hr1fl830hhjb6myvj0-python3.14-packaging-25.0/lib/python3.14/site-packages/packaging/markers.py&quot;, line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File &quot;/nix/store/b0z5vgmamp4p79hr1fl830hhjb6myvj0-python3.14-packaging-25.0/lib/python3.14/site-packages/packaging/markers.py&quot;, line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b0z5vgmamp4p79hr1fl830hhjb6myvj0-python3.14-packaging-25.0/lib/python3.14/site-packages/packaging/markers.py&quot;, line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b0z5vgmamp4p79hr1fl830hhjb6myvj0-python3.14-packaging-25.0/lib/python3.14/site-packages/packaging/specifiers.py&quot;, line 552, in contains
    normalized_item = _coerce_version(item)
  File &quot;/nix/store/b0z5vgmamp4p79hr1fl830hhjb6myvj0-python3.14-packaging-25.0/lib/python3.14/site-packages/packaging/specifiers.py&quot;, line 28, in _coerce_version
    version = Version(version)
  File &quot;/nix/store/b0z5vgmamp4p79hr1fl830hhjb6myvj0-python3.14-packaging-25.0/lib/python3.14/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;6.11.0-1018-azure&#x27;</pre>
