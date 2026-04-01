From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymdown-extensions: 10.20 -> 10.21.2
Date: Wed, 01 Apr 2026 16:48:30 +0000
Message-ID: <505718.c4171482900@nixpkgs.nixlore.dev>
In-Reply-To: <505718@nixpkgs.nixlore.dev>
References: <505718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505718#issuecomment-4171482900
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505718`
Commit: `f1edd7c19ef2f0fb5a4842ae12373e263fa3789f`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 6 packages failed to build:

- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist

  :white_check_mark: 151 packages built:

- ark-pixel-font
- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- ha-mcp
- ha-mcp.dist
- hydrus
- hydrus.doc
- internalallthethings
- internalallthethings.doc
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- mcp-nixos
- mcp-nixos.dist
- md2pdf
- md2pdf.dist
- netbox (netbox_4_5)
- ntfy-sh
- open-webui
- open-webui.dist
- oterm
- oterm.dist
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.cyclopts
- python313Packages.cyclopts.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-embed-file-plugin
- python313Packages.mkdocs-embed-file-plugin.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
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
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymdown-extensions
- python313Packages.pymdown-extensions.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.cyclopts
- python314Packages.cyclopts.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
- python314Packages.mkdocs-embed-file-plugin
- python314Packages.mkdocs-embed-file-plugin.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-macros-plugin.dist
- python314Packages.mkdocs-material
- python314Packages.mkdocs-material.dist
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-mermaid2-plugin.dist
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-redoc-tag.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocs-table-reader-plugin.dist
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.mkdocstrings-python.dist
- python314Packages.mkdocstrings.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymdown-extensions
- python314Packages.pymdown-extensions.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- zensical
- zensical.dist

---

Error logs: `x86_64-linux`

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/ywgzz7axzv716wm6jk0gbkgwzrshvyfn-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/igngag26wa688s117s1114fmjxqj8a2m-python3.14-netbox-plugin-prometheus-sd-1.2.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-qrcode
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/v67nq7kwzvzxh4bdpgvnsggc2rdnizs1-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/ppzdk8v13p0blp4gjfnirhhd9vkpxc36-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>
