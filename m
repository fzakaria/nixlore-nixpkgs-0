From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-material: 9.7.1 -> 9.7.6
Date: Tue, 24 Mar 2026 02:09:09 +0000
Message-ID: <502490.c4114888546@nixpkgs.nixlore.dev>
In-Reply-To: <502490@nixpkgs.nixlore.dev>
References: <502490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502490#issuecomment-4114888546
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502490`
Commit: [`37b21f065623c943550d13b78fdec784f51c0060`](https://github.com/NixOS/nixpkgs/commit/37b21f065623c943550d13b78fdec784f51c0060) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37b21f065623c943550d13b78fdec784f51c0060..pull/502490/head))
Merge: [`f02af28ebf86ebcf37298993b9c7713c50161971`](https://github.com/NixOS/nixpkgs/commit/f02af28ebf86ebcf37298993b9c7713c50161971)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23467414091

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

  :white_check_mark: 100 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- hydrus
- hydrus.doc
- internalallthethings
- internalallthethings.doc
- netbox (netbox_4_5)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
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
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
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

---

Error logs: `x86_64-linux`

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/pjcpjiw5vvimw0rwqgs62mq8n4bsjajw-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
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
  File &quot;/nix/store/nz513whjq83kbsya4cyczshbpg9mi50w-python3.14-netbox-plugin-prometheus-sd-1.2.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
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
  File &quot;/nix/store/008l9ypwjrg5sry69qjp9673yb05a8az-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/hp13x4j8sbziinmrfvmv1r0761ca9307-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 6 packages failed to build:

- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist

  :white_check_mark: 100 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- hydrus
- hydrus.doc
- internalallthethings
- internalallthethings.doc
- netbox (netbox_4_5)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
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
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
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

---

Error logs: `aarch64-linux`

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/8x0giha6m7n5mkbx26cmjy6i2bid961y-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/vpxv0s61nfn044byv1izh2yq0dx9pz8k-python3.14-netbox-plugin-prometheus-sd-1.2.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-qrcode
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/ra12h9yz45a32zl0yzyznihya8bf5xbr-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/fzilw283r2jyf50695mmkx88q2f3sglm-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/qf1jjsmrrl8123ngyfh7prjd9vglfw55-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 24 packages failed to build:

- netbox (netbox_4_5)
- ntfy-sh
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

  :white_check_mark: 60 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- internalallthethings
- internalallthethings.doc
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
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
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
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
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocs-table-reader-plugin.dist
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.mkdocstrings-python.dist
- python314Packages.mkdocstrings.dist

---

Error logs: `x86_64-darwin`

ntfy-sh
<pre> │  will introduce backward-incompatible changes, including:
 │
 │  × All plugins will stop working – the plugin system has been removed
 │  × All theme overrides will break – the theming system has been rewritten
 │  × No migration path exists – existing projects cannot be upgraded
 │  × Closed contribution model – community members can&#x27;t report bugs
 │  × Currently unlicensed – unsuitable for production use
 │
 │  Our full analysis:
 │
 │  https://squidfunk.github.io/mkdocs-material/blog/2026/02/18/mkdocs-2.0/

INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/build/nix-14674-1705491578/source/server/docs
INFO    -  Doc file &#x27;config.md&#x27; contains a link &#x27;#read-replicas&#x27;, but there is no such anchor on this page.
INFO    -  Documentation built in 8.59 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:524:26: undefined: maybeRunAsService
cmd/serve.go:532:5: undefined: sigHandlerConfigReload</pre>

python313Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 1.67s =========================</pre>

python314Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 1.34s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 9 packages failed to build:

- hydrus
- hydrus.doc
- ntfy-sh
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist

  :white_check_mark: 81 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- internalallthethings
- internalallthethings.doc
- netbox (netbox_4_5)
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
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
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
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

---

Error logs: `aarch64-darwin`

ntfy-sh
<pre> │  will introduce backward-incompatible changes, including:
 │
 │  × All plugins will stop working – the plugin system has been removed
 │  × All theme overrides will break – the theming system has been rewritten
 │  × No migration path exists – existing projects cannot be upgraded
 │  × Closed contribution model – community members can&#x27;t report bugs
 │  × Currently unlicensed – unsuitable for production use
 │
 │  Our full analysis:
 │
 │  https://squidfunk.github.io/mkdocs-material/blog/2026/02/18/mkdocs-2.0/

INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/build/nix-7014-4042011934/source/server/docs
INFO    -  Doc file &#x27;config.md&#x27; contains a link &#x27;#read-replicas&#x27;, but there is no such anchor on this page.
INFO    -  Documentation built in 2.82 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:524:26: undefined: maybeRunAsService
cmd/serve.go:532:5: undefined: sigHandlerConfigReload</pre>

python313Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 0.90s =========================</pre>

python314Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 0.75s =========================</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/49ar94f9jj39pzdvm90yj44v8kjn1cy9-python3.14-netbox-plugin-prometheus-sd-1.2.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/h5ldbpzqipig4j5b04p58qbxxv1v0hi2-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/h5ldbpzqipig4j5b04p58qbxxv1v0hi2-netbox-4.5.5/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/h5ldbpzqipig4j5b04p58qbxxv1v0hi2-netbox-4.5.5/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/h5ldbpzqipig4j5b04p58qbxxv1v0hi2-netbox-4.5.5/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/h5ldbpzqipig4j5b04p58qbxxv1v0hi2-netbox-4.5.5/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/ddj2w2shgmg00mih52vjy48dpxjm64ip-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>
