From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xlrd: migrate to pyproject
Date: Tue, 16 Jun 2026 13:41:13 +0000
Message-ID: <532303.c4719389989@nixpkgs.nixlore.dev>
In-Reply-To: <532303@nixpkgs.nixlore.dev>
References: <532303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532303#issuecomment-4719389989
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532303`
Commit: [`16ca6be93319ef526f9b48c0bbbe29e66bd8f5a9`](https://github.com/NixOS/nixpkgs/commit/16ca6be93319ef526f9b48c0bbbe29e66bd8f5a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16ca6be93319ef526f9b48c0bbbe29e66bd8f5a9..pull/532303/head))
Merge: [`2c2e3a449709cdffeca71f300b9b1adca95af894`](https://github.com/NixOS/nixpkgs/commit/2c2e3a449709cdffeca71f300b9b1adca95af894)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27616571905

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- odoo19
- odoo19.dist

  :white_check_mark: 197 packages built:

- adscan
- adscan.dist
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- convertx
- credsweeper (python313Packages.credsweeper)
- credsweeper.dist (python313Packages.credsweeper.dist)
- csvkit
- csvkit.dist
- glitchtip
- inventree
- inventree.dist
- markitdown-mcp
- markitdown-mcp.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-attachments.dist (python313Packages.netbox-attachments.dist)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-config-backup.dist
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-contract.dist (python313Packages.netbox-contract.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-interface-synchronization.dist (python313Packages.netbox-interface-synchronization.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-napalm-plugin.dist (python313Packages.netbox-napalm-plugin.dist)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-qrcode.dist (python313Packages.netbox-qrcode.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- netboxPlugins.netbox-topology-views.dist (python313Packages.netbox-topology-views.dist)
- odoo18
- odoo18.dist
- open-webui
- open-webui.dist
- peering-manager
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- pretalx
- pretalx.dist
- pretalx.static
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.agate-excel
- python313Packages.agate-excel.dist
- python313Packages.canmatrix
- python313Packages.canmatrix.dist
- python313Packages.csvw
- python313Packages.csvw.dist
- python313Packages.daft
- python313Packages.daft.dist
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.nemosis
- python313Packages.nemosis.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-ods.dist
- python313Packages.pyexcel-xls
- python313Packages.pyexcel-xls.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.python-benedict
- python313Packages.python-benedict.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.xlrd
- python313Packages.xlrd.dist
- python314Packages.agate-excel
- python314Packages.agate-excel.dist
- python314Packages.canmatrix
- python314Packages.canmatrix.dist
- python314Packages.credsweeper
- python314Packages.credsweeper.dist
- python314Packages.csvw
- python314Packages.csvw.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist
- python314Packages.django-tables2
- python314Packages.django-tables2.dist
- python314Packages.frictionless
- python314Packages.frictionless.dist
- python314Packages.glueviz
- python314Packages.glueviz.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.misaki
- python314Packages.misaki.dist
- python314Packages.nemosis
- python314Packages.nemosis.dist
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
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.phonemizer
- python314Packages.phonemizer.dist
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-ods.dist
- python314Packages.pyexcel-xls
- python314Packages.pyexcel-xls.dist
- python314Packages.pylint-django
- python314Packages.pylint-django.dist
- python314Packages.python-benedict
- python314Packages.python-benedict.dist
- python314Packages.segments
- python314Packages.segments.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- python314Packages.xlrd
- python314Packages.xlrd.dist
- strictdoc
- strictdoc.dist
- tandoor-recipes
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- visidata
- visidata.dist

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- odoo19
- odoo19.dist

  :x: 6 packages failed to build:

- adscan
- adscan.dist
- credsweeper (python313Packages.credsweeper)
- credsweeper.dist (python313Packages.credsweeper.dist)
- python314Packages.credsweeper
- python314Packages.credsweeper.dist

  :white_check_mark: 187 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- convertx
- csvkit
- csvkit.dist
- glitchtip
- inventree
- inventree.dist
- markitdown-mcp
- markitdown-mcp.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-attachments.dist (python313Packages.netbox-attachments.dist)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-config-backup.dist
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-contract.dist (python313Packages.netbox-contract.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-interface-synchronization.dist (python313Packages.netbox-interface-synchronization.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-napalm-plugin.dist (python313Packages.netbox-napalm-plugin.dist)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-qrcode.dist (python313Packages.netbox-qrcode.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- netboxPlugins.netbox-topology-views.dist (python313Packages.netbox-topology-views.dist)
- odoo18
- odoo18.dist
- open-webui
- open-webui.dist
- peering-manager
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- pretalx
- pretalx.dist
- pretalx.static
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.agate-excel
- python313Packages.agate-excel.dist
- python313Packages.canmatrix
- python313Packages.canmatrix.dist
- python313Packages.csvw
- python313Packages.csvw.dist
- python313Packages.daft
- python313Packages.daft.dist
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.nemosis
- python313Packages.nemosis.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-ods.dist
- python313Packages.pyexcel-xls
- python313Packages.pyexcel-xls.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.python-benedict
- python313Packages.python-benedict.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.xlrd
- python313Packages.xlrd.dist
- python314Packages.agate-excel
- python314Packages.agate-excel.dist
- python314Packages.canmatrix
- python314Packages.canmatrix.dist
- python314Packages.csvw
- python314Packages.csvw.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist
- python314Packages.django-tables2
- python314Packages.django-tables2.dist
- python314Packages.frictionless
- python314Packages.frictionless.dist
- python314Packages.glueviz
- python314Packages.glueviz.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.misaki
- python314Packages.misaki.dist
- python314Packages.nemosis
- python314Packages.nemosis.dist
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
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.phonemizer
- python314Packages.phonemizer.dist
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-ods.dist
- python314Packages.pyexcel-xls
- python314Packages.pyexcel-xls.dist
- python314Packages.pylint-django
- python314Packages.pylint-django.dist
- python314Packages.python-benedict
- python314Packages.python-benedict.dist
- python314Packages.segments
- python314Packages.segments.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- python314Packages.xlrd
- python314Packages.xlrd.dist
- strictdoc
- strictdoc.dist
- tandoor-recipes
- visidata
- visidata.dist

---

Error logs: `aarch64-linux`

credsweeper
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_app.py::TestApp::test_external_ml_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_external_ml_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_p - AssertionError: &#x27;&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[591 chars]s.\n&#x27;
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
+ Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
+ Error in cpuinfo: failed to parse both lists of possible and present processors
+ onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features.
+ onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0
+ onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features.
FAILED tests/test_app.py::TestApp::test_it_works_n - AssertionError: &#x27;usage: python -m credsweeper [-h] (--path[880 chars]ired&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[1510 chars]ired&#x27;
- usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present Error in cpuinfo: failed to parse both lists of possible and present processors onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features. onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0 onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features. usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
FAILED tests/test_app.py::TestApp::test_log_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_log_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_no_filters_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_rules_ml_n - AssertionError: 0 != 630
= 9 failed, 1156 passed, 1 skipped, 26 deselected, 41 warnings in 190.41s (0:03:10) =</pre>

python314Packages.credsweeper
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_app.py::TestApp::test_external_ml_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_external_ml_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_p - AssertionError: &#x27;&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[591 chars]s.\n&#x27;
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
+ Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
+ Error in cpuinfo: failed to parse both lists of possible and present processors
+ onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features.
+ onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0
+ onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features.
FAILED tests/test_app.py::TestApp::test_it_works_n - AssertionError: &#x27;usage: python -m credsweeper [-h] (--path[880 chars]ired&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[1510 chars]ired&#x27;
- usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present Error in cpuinfo: failed to parse both lists of possible and present processors onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features. onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0 onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features. usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
FAILED tests/test_app.py::TestApp::test_log_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_log_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_no_filters_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_rules_ml_n - AssertionError: 0 != 630
= 9 failed, 1156 passed, 1 skipped, 26 deselected, 3 warnings in 364.42s (0:06:04) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- odoo19
- odoo19.dist

  :x: 4 packages failed to build:

- python313Packages.glueviz
- python313Packages.glueviz.dist
- python314Packages.glueviz
- python314Packages.glueviz.dist

  :white_check_mark: 77 packages built:

- credsweeper (python313Packages.credsweeper)
- credsweeper.dist (python313Packages.credsweeper.dist)
- csvkit
- csvkit.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- odoo18
- odoo18.dist
- python313Packages.agate-excel
- python313Packages.agate-excel.dist
- python313Packages.canmatrix
- python313Packages.canmatrix.dist
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-ods.dist
- python313Packages.pyexcel-xls
- python313Packages.pyexcel-xls.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.python-benedict
- python313Packages.python-benedict.dist
- python313Packages.xlrd
- python313Packages.xlrd.dist
- python314Packages.agate-excel
- python314Packages.agate-excel.dist
- python314Packages.canmatrix
- python314Packages.canmatrix.dist
- python314Packages.credsweeper
- python314Packages.credsweeper.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist
- python314Packages.django-tables2
- python314Packages.django-tables2.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-ods.dist
- python314Packages.pyexcel-xls
- python314Packages.pyexcel-xls.dist
- python314Packages.pylint-django
- python314Packages.pylint-django.dist
- python314Packages.python-benedict
- python314Packages.python-benedict.dist
- python314Packages.xlrd
- python314Packages.xlrd.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 4 packages failed to build:

- python313Packages.glueviz
- python313Packages.glueviz.dist
- python314Packages.glueviz
- python314Packages.glueviz.dist

  :white_check_mark: 117 packages built:

- credsweeper (python313Packages.credsweeper)
- credsweeper.dist (python313Packages.credsweeper.dist)
- csvkit
- csvkit.dist
- markitdown-mcp
- markitdown-mcp.dist
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-bgp.dist (python313Packages.netbox-bgp.dist)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-custom-objects.dist
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-data-flows.dist
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-documents.dist (python313Packages.netbox-documents.dist)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-floorplan-plugin.dist (python313Packages.netbox-floorplan-plugin.dist)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-inventory.dist
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lifecycle.dist
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-lists.dist
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-plugin-prometheus-sd.dist (python313Packages.netbox-plugin-prometheus-sd.dist)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-reorder-rack.dist (python313Packages.netbox-reorder-rack.dist)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-routing.dist (python313Packages.netbox-routing.dist)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-secrets.dist
- netboxPlugins.netbox-security
- netboxPlugins.netbox-security.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.agate-excel
- python313Packages.agate-excel.dist
- python313Packages.canmatrix
- python313Packages.canmatrix.dist
- python313Packages.csvw
- python313Packages.csvw.dist
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.nemosis
- python313Packages.nemosis.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-ods.dist
- python313Packages.pyexcel-xls
- python313Packages.pyexcel-xls.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.python-benedict
- python313Packages.python-benedict.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.xlrd
- python313Packages.xlrd.dist
- python314Packages.agate-excel
- python314Packages.agate-excel.dist
- python314Packages.canmatrix
- python314Packages.canmatrix.dist
- python314Packages.credsweeper
- python314Packages.credsweeper.dist
- python314Packages.csvw
- python314Packages.csvw.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist
- python314Packages.django-tables2
- python314Packages.django-tables2.dist
- python314Packages.frictionless
- python314Packages.frictionless.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.nemosis
- python314Packages.nemosis.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-ods.dist
- python314Packages.pyexcel-xls
- python314Packages.pyexcel-xls.dist
- python314Packages.pylint-django
- python314Packages.pylint-django.dist
- python314Packages.python-benedict
- python314Packages.python-benedict.dist
- python314Packages.segments
- python314Packages.segments.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- python314Packages.xlrd
- python314Packages.xlrd.dist
- tandoor-recipes
- unstructured-api
- visidata
- visidata.dist
