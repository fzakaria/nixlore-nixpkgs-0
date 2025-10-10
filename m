From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqttx: 1.11.1 -> 1.12.1
Date: Fri, 10 Oct 2025 19:55:51 +0000
Message-ID: <450647.c3392140955@nixpkgs.nixlore.dev>
In-Reply-To: <450647@nixpkgs.nixlore.dev>
References: <450647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450647#issuecomment-3392140955
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450647`
Commit: `2a523b30970a898dfc2c92ca36d97e5aa9db4a03`

---
### `x86_64-linux`

  :fast_forward: 28 packages marked as broken and skipped:

- haskellPackages.batchd-libvirt
- haskellPackages.batchd-libvirt.doc
- haskellPackages.bbi
- haskellPackages.bbi.doc
- haskellPackages.bioinformatics-toolkit
- haskellPackages.bioinformatics-toolkit.data
- haskellPackages.bioinformatics-toolkit.doc
- haskellPackages.birch-beer
- haskellPackages.birch-beer.doc
- haskellPackages.clustering
- haskellPackages.clustering.doc
- haskellPackages.differential
- haskellPackages.differential.doc
- haskellPackages.hierarchical-spectral-clustering
- haskellPackages.hierarchical-spectral-clustering.doc
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- haskellPackages.modularity
- haskellPackages.modularity.doc
- haskellPackages.spectral-clustering
- haskellPackages.spectral-clustering.doc
- haskellPackages.too-many-cells
- haskellPackages.too-many-cells.doc
- haskellPackages.xgboost-haskell
- haskellPackages.xgboost-haskell.doc
- htcondor
- jasp-desktop
- qubes-core-vchan-xen

  :x: 22 packages failed to build:

- haskellPackages.H
- haskellPackages.H.doc
- haskellPackages.convert-annotation
- haskellPackages.convert-annotation.doc
- haskellPackages.ihaskell-inline-r
- haskellPackages.ihaskell-inline-r.doc
- haskellPackages.inline-r
- haskellPackages.inline-r.doc
- mgmt
- multipass
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- sage
- sageWithDoc
- spark
- spark_3_4

  :white_check_mark: 193 packages built:

- R
- R.tex
- apache-answer
- appvm
- audiobookshelf
- authelia
- bash-language-server
- bumpp
- changelogen
- collectd
- cspell
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- equibop
- equicord
- fdroidserver
- fdroidserver.dist
- fedistar
- folo
- foundry
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- git-unroll
- gitify
- gnome-boxes
- golden-cheetah-bin
- guestfs-tools
- gui-for-clash
- gui-for-singbox
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- ipxe
- jetbrains.dataspell
- jiratui
- jiratui.dist
- legcord
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- memos
- minikube
- mongodb-atlas-cli
- moonlight
- mqttx
- mqttx-cli
- n8n
- ni
- ocamlPackages.ocaml-r
- ocamlPackages.ocaml_libvirt
- openlist
- paperless-ngx
- paperless-ngx.dist
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- pixiecore
- pnpm
- pocket-id
- podman-bootc
- podman-desktop
- postgresql13Packages.plr
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresql18Packages.plr
- prometheus-libvirt-exporter
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.rchitect
- python312Packages.rchitect.dist
- python312Packages.rpy2
- python312Packages.rpy2-rinterface
- python312Packages.rpy2-rinterface.dist
- python312Packages.rpy2-robjects
- python312Packages.rpy2-robjects.dist
- python312Packages.rpy2.dist
- python312Packages.xen
- python312Packages.xen.boot
- python312Packages.xen.dev
- python312Packages.xen.doc
- python312Packages.xen.man
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.rchitect
- python313Packages.rchitect.dist
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-rinterface.dist
- python313Packages.rpy2-robjects
- python313Packages.rpy2-robjects.dist
- python313Packages.rpy2.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python313Packages.xgboost
- python313Packages.xgboost.dist
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quarto
- rWrapper
- radian
- radian.dist
- radianWrapper
- renovate
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_3_5.ruby-libvirt
- sftool-gui
- signal-desktop
- spip
- splayer
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- tests.pkg-config.defaultPkgConfigPackages.libR
- trigger-control
- typespec
- umami
- vagrant
- vencord
- vencord-web-extension
- vesktop
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- vivaldi
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vscode-extensions.reditorsupport.r
- vue-language-server
- webcord-vencord
- xen-guest-agent
- xgboost
- xgboostWithCuda
- yap
- youtube-music
- zipline

---

Error logs: `x86_64-linux`

haskellPackages.inline-r
<pre>  tests/shootout/fastaredux.R:        OK (0.99s)
  tests/shootout/mandelbrot-noout.R:  OK (1.41s)
  tests/shootout/nbody.R:             OK (2.02s)
  tests/shootout/pidigits.R:          OK (19.95s)
  tests/shootout/spectralnorm-math.R: OK (1.68s)
  tests/shootout/spectralnorm.R:      OK (2.41s)

All 8 tests passed (32.88s)
Test suite test-shootout: PASS
Test suite logged to: dist/test/inline-r-1.0.2-test-shootout.log
Test suite test-qq: RUNNING...
Test suite test-qq: FAIL
Test suite logged to: dist/test/inline-r-1.0.2-test-qq.log
Test suite test-env1: RUNNING...
initialize respects R_LIBS env: OK (0.85s)

All 1 tests passed (0.85s)
Test suite test-env1: PASS
Test suite logged to: dist/test/inline-r-1.0.2-test-env1.log
4 of 5 test suites (4 of 5 test cases) passed.</pre>

mgmt
<pre>substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn&#x27;t match anything in file &#x27;./vendor/google.golang.org/grpc/Makefile&#x27;
substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn&#x27;t match anything in file &#x27;./vendor/gopkg.in/src-d/go-billy.v4/Makefile&#x27;
substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn&#x27;t match anything in file &#x27;./vendor/gopkg.in/src-d/go-git.v4/Makefile&#x27;
patching script interpreter paths in misc/header.sh
misc/header.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash&quot;
bash: line 1: git: command not found
bash: line 1: git: command not found
Generating: lexer...
Generating: parser...
Generating: interpolation...
Generating: type kind strings...
Generating: funcs...
Building subPackage ./.
# github.com/purpleidea/mgmt/lang/funcs/core
lang/funcs/core/generated_funcs.go:2060:20: undefined: runtime.Bool
lang/funcs/core/generated_funcs.go:2075:20: undefined: runtime.Bytes
lang/funcs/core/generated_funcs.go:2089:20: undefined: runtime.Float64
lang/funcs/core/generated_funcs.go:2102:20: undefined: runtime.Int64
lang/funcs/core/generated_funcs.go:2116:20: undefined: runtime.String
lang/funcs/core/generated_funcs.go:2353:14: undefined: strings.HasPrefixFold</pre>

python312Packages.pgmpy
<pre>pgmpy/tests/test_inference/test_ApproxInference.py: 30 warnings
  /build/source/pgmpy/inference/ApproxInference.py:76: FutureWarning: The default of observed=False is deprecated and will be changed to True in a future version of pandas. Pass observed=False to retain current behavior or observed=True to adopt the future default and silence this warning.
    samples.groupby(variables).size() / samples.shape[0], state_names

pgmpy/tests/test_inference/test_ApproxInference.py: 16 warnings
  /build/source/pgmpy/inference/ApproxInference.py:81: FutureWarning: The default of observed=False is deprecated and will be changed to True in a future version of pandas. Pass observed=False to retain current behavior or observed=True to adopt the future default and silence this warning.
    samples.groupby([var]).size() / samples.shape[0], state_names

pgmpy/tests/test_models/test_DiscreteBayesianNetwork.py: 10 warnings
  /build/source/pgmpy/models/DiscreteBayesianNetwork.py:720: FutureWarning: DataFrameGroupBy.apply operated on the grouping columns. This behavior is deprecated, and in a future version of pandas the grouping columns will be excluded from the operation. Either pass `include_groups=False` to exclude the groupings or explicitly select the grouping columns after groupby to silence this warning.
    data_unique_indexes = data.groupby(list(data.columns), dropna=False).apply(

pgmpy/tests/test_models/test_MarkovNetwork.py::TestMarkovNetworkMethods::test_bayesian_model
  /build/source/pgmpy/models/MarkovNetwork.py:475: RuntimeWarning: invalid value encountered in scalar divide
    S_by_C = {key: S[key] / C[key] for key in S}

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_models/test_FunctionalBayesianNetwork.py::TestFBNMethods::test_fit_complex_svi - AssertionError: tensor(0.5183, requires_grad=True) != 0.316 within 0.2 delta (tensor(0.2023, grad_fn=&lt;AbsBackward0&gt;) difference)
= 1 failed, 1069 passed, 15 skipped, 25 deselected, 551 warnings in 21546.48s (5:59:06) =</pre>

python312Packages.syne-tune
<pre>tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list0]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list1]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /build/source/tst/schedulers/test_botorch_transfer.py:95: DeprecationWarning: __array__ implementation doesn&#x27;t accept a copy keyword, so passing copy=False failed. __array__ must implement &#x27;dtype&#x27; and &#x27;copy&#x27; keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
    for encoding in np.array(scheduler.searcher._config_to_feature_matrix(old_confs)):

tst/test_config_space.py::test_convert_config_space
tst/test_config_space.py::test_convert_config_space
  /nix/store/mf9kxslzv5km8gpdwp9hf2r0x76gwp2n-python3.12-ray-2.49.2/lib/python3.12/site-packages/ray/tune/search/sample.py:178: RayDeprecationWarning: The `base` argument is deprecated. Please remove it as it is not actually needed in this method.
    _warn_for_base()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/experiments/test_plotting.py::test_filter_final_row_per_trial - Failed: Timeout (&gt;1.0s) from pytest-timeout.
FAILED tst/schedulers/bayesopt/gpautograd/test_posterior_state.py::test_incremental_update - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED tst/schedulers/bayesopt/test_bayesopt_ei.py::test_optimization_improves - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED tst/trial_backend/test_local_trial_backend.py::test_local_backend_checkpoint - Failed: Timeout (&gt;7.0s) from pytest-timeout.
FAILED tst/trial_backend/test_python_backend.py::test_python_backend - Failed: Timeout (&gt;5.0s) from pytest-timeout.
FAILED tst/tuners/test_wait_trial_completion_when_stopping.py::test_tuner_wait_trial_completion_when_stopping[True-Completed] - Failed: Timeout (&gt;5.0s) from pytest-timeout.
= 6 failed, 548 passed, 87 skipped, 4 deselected, 20 warnings in 212.40s (0:03:32) =</pre>

python313Packages.syne-tune
<pre>
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list0]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list1]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /build/source/tst/schedulers/test_botorch_transfer.py:95: DeprecationWarning: __array__ implementation doesn&#x27;t accept a copy keyword, so passing copy=False failed. __array__ must implement &#x27;dtype&#x27; and &#x27;copy&#x27; keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
    for encoding in np.array(scheduler.searcher._config_to_feature_matrix(old_confs)):

tst/test_config_space.py::test_convert_config_space
tst/test_config_space.py::test_convert_config_space
  /nix/store/4mvdmqpbc4xbf931zv67f78ig3mmq7rf-python3.13-ray-2.49.2/lib/python3.13/site-packages/ray/tune/search/sample.py:178: RayDeprecationWarning: The `base` argument is deprecated. Please remove it as it is not actually needed in this method.
    _warn_for_base()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/experiments/test_plotting.py::test_filter_final_row_per_trial - Failed: Timeout (&gt;1.0s) from pytest-timeout.
FAILED tst/schedulers/bayesopt/test_bayesopt_ei.py::test_optimization_improves - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED tst/schedulers/bayesopt/test_bayesopt_eipu.py::test_value_same_as_with_gradient - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED tst/trial_backend/test_local_trial_backend.py::test_local_backend_checkpoint - Failed: Timeout (&gt;7.0s) from pytest-timeout.
FAILED tst/trial_backend/test_python_backend.py::test_python_backend - Failed: Timeout (&gt;5.0s) from pytest-timeout.
= 5 failed, 549 passed, 87 skipped, 4 deselected, 21 warnings in 214.05s (0:03:34) =</pre>
