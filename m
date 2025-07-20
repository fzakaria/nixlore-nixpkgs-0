From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.7.0 -> 2.8.0
Date: Sun, 20 Jul 2025 15:57:50 +0000
Message-ID: <426328.c3094618030@nixpkgs.nixlore.dev>
In-Reply-To: <426328@nixpkgs.nixlore.dev>
References: <426328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426328#issuecomment-3094618030
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426328`
Commit: `6c631ec418f8ba6d7f503ea08874c820a5a1e15d`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- supergee

  :white_check_mark: 225 packages built:

- dolfinx
- exo
- exo.dist
- gemmi (python313Packages.gemmi)
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.ducc0
- python312Packages.ducc0.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.fenics-basix
- python312Packages.fenics-basix.dist
- python312Packages.fenics-ffcx
- python312Packages.fenics-ffcx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gemmi
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.hist
- python312Packages.hist.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.meeko
- python312Packages.meeko.dist
- python312Packages.mim-solvers
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.nanoeigenpy
- python312Packages.nanoeigenpy.dev
- python312Packages.nanoeigenpy.doc
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.proxsuite
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.proxsuite.doc
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.qpsolvers
- python312Packages.qpsolvers.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.units-llnl
- python312Packages.units-llnl.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vector
- python312Packages.vector.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.boost-histogram
- python313Packages.boost-histogram.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.ducc0
- python313Packages.ducc0.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.fenics-basix
- python313Packages.fenics-basix.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.hist
- python313Packages.hist.dist
- python313Packages.islpy
- python313Packages.islpy.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.meeko
- python313Packages.meeko.dist
- python313Packages.mim-solvers
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.nanobind
- python313Packages.nanobind.dist
- python313Packages.nanoeigenpy
- python313Packages.nanoeigenpy.dev
- python313Packages.nanoeigenpy.doc
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.proxsuite
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.proxsuite.doc
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.reikna
- python313Packages.reikna.dist
- python313Packages.soxr
- python313Packages.soxr.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.units-llnl
- python313Packages.units-llnl.dist
- python313Packages.vector
- python313Packages.vector.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- voicevox
- voicevox-engine
- voicevox-engine.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

beets
<pre>SKIPPED [1] test/test_importer.py:1295: write me
SKIPPED [1] test/test_library.py:455: unimplemented: #359
SKIPPED [1] test/test_library.py:466: unimplemented: #359
SKIPPED [1] test/test_m3ufile.py:119: win32
SKIPPED [1] test/test_m3ufile.py:71: win32
SKIPPED [1] test/test_ui.py:355: not yet implemented
SKIPPED [1] test/test_ui.py:1401: bash-completion script not found
SKIPPED [1] test/test_util.py:128: fs is case sensitive
SKIPPED [1] test/test_util.py:94: unimplemented: #359
XFAIL test/plugins/test_player.py::BPDControlTest::test_implements_control - reason:
XFAIL test/plugins/test_player.py::BPDQueueTest::test_implements_queue - reason:
XFAIL test/plugins/test_player.py::BPDDatabaseTest::test_implements_database - reason:
XFAIL test/plugins/test_player.py::BPDMountsTest::test_implements_mounts - reason:
XFAIL test/plugins/test_player.py::BPDStickerTest::test_implements_stickers - reason:
XFAIL test/plugins/test_player.py::BPDPartitionTest::test_implements_partitions - reason:
XFAIL test/plugins/test_player.py::BPDDeviceTest::test_implements_devices - reason:
XFAIL test/plugins/test_player.py::BPDReflectionTest::test_implements_reflection - reason:
XFAIL test/plugins/test_player.py::BPDPeersTest::test_implements_peers - reason:
FAILED test/plugins/test_player.py::BPDPlaybackTest::test_cmd_consume - TimeoutError: timed out
= 1 failed, 1856 passed, 47 skipped, 1 deselected, 9 xfailed, 73 warnings in 400.03s (0:06:40) =</pre>

beets-unstable
<pre>SKIPPED [1] test/test_importer.py:1295: write me
SKIPPED [1] test/test_library.py:455: unimplemented: #359
SKIPPED [1] test/test_library.py:466: unimplemented: #359
SKIPPED [1] test/test_m3ufile.py:119: win32
SKIPPED [1] test/test_m3ufile.py:71: win32
SKIPPED [1] test/test_ui.py:355: not yet implemented
SKIPPED [1] test/test_ui.py:1401: bash-completion script not found
SKIPPED [1] test/test_util.py:128: fs is case sensitive
SKIPPED [1] test/test_util.py:94: unimplemented: #359
XFAIL test/plugins/test_player.py::BPDControlTest::test_implements_control - reason:
XFAIL test/plugins/test_player.py::BPDQueueTest::test_implements_queue - reason:
XFAIL test/plugins/test_player.py::BPDDatabaseTest::test_implements_database - reason:
XFAIL test/plugins/test_player.py::BPDMountsTest::test_implements_mounts - reason:
XFAIL test/plugins/test_player.py::BPDStickerTest::test_implements_stickers - reason:
XFAIL test/plugins/test_player.py::BPDPartitionTest::test_implements_partitions - reason:
XFAIL test/plugins/test_player.py::BPDDeviceTest::test_implements_devices - reason:
XFAIL test/plugins/test_player.py::BPDReflectionTest::test_implements_reflection - reason:
XFAIL test/plugins/test_player.py::BPDPeersTest::test_implements_peers - reason:
FAILED test/plugins/test_player.py::BPDPlaybackTest::test_cmd_consume - TimeoutError: timed out
= 1 failed, 1856 passed, 47 skipped, 1 deselected, 9 xfailed, 73 warnings in 435.92s (0:07:15) =</pre>

python312Packages.fenics-dolfinx
<pre>[2025-07-20 14:04:30.512] [info] Got 3 index_maps
[2025-07-20 14:04:30.512] [debug] Elapsed wall, usr, sys time: 0.000000, 0.000000, 0.000000 (Compute dof reordering map)
[2025-07-20 14:04:30.512] [info] Get global indices
[2025-07-20 14:04:30.512] [debug] Elapsed wall, usr, sys time: 0.000000, 0.000000, 0.000000 (Build dofmap data)
[2025-07-20 14:04:30.528] [info] Compute face permutations
[2025-07-20 14:04:30.528] [info] Computing permutations for face type 0
[2025-07-20 14:04:30.528] [info] Compute edge permutations
[2025-07-20 14:04:30.528] [debug] Elapsed wall, usr, sys time: 0.000000, 0.000000, 0.000000 (Compute entity permutations)
[2025-07-20 14:04:30.529] [info] Column ghost size increased from 0 to 0
[2025-07-20 14:04:30.529] [debug] Elapsed wall, usr, sys time: 0.000000, 0.000000, 0.000000 (SparsityPattern::finalize)
=============================== warnings summary ===============================
test/unit/fem/test_expression.py::test_facet_expression[complex64]
test/unit/fem/test_expression.py::test_facet_expression[complex128]
  /nix/store/idgab2h44hz9sxbzik1r64kiyngwc9i1-python3.12-fenics-ffcx-0.9.0/lib/python3.12/site-packages/ffcx/element_interface.py:47: ComplexWarning: Casting complex values to real discards the imaginary part
    return np.asarray(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/fem/test_petsc_discrete_operators.py::TestPETScDiscreteOperators::test_nonaffine_discrete_operator_petsc - TimeoutError: JIT compilation timed out, probably due to a failed previous ...
= 1 failed, 2501 passed, 79 skipped, 23 xfailed, 5 xpassed, 2 warnings in 747.77s (0:12:27) =</pre>

python312Packages.kserve
<pre>The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_list_handler - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
	class_name: ProxyActor
	actor_id: 48c346bf20fa5918caba519901000000
	pid: 2837
	name: SERVE_PROXY_ACTOR-100c6ffab70c1afdf4e8509da55a7813d2c709c44be93ceb09cf309c
	namespace: serve
	ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_health_handler - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
	class_name: ProxyActor
	actor_id: 48c346bf20fa5918caba519901000000
	pid: 2837
	name: SERVE_PROXY_ACTOR-100c6ffab70c1afdf4e8509da55a7813d2c709c44be93ceb09cf309c
	namespace: serve
	ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
====== 1 failed, 345 passed, 22 warnings, 10 errors in 409.70s (0:06:49) =======</pre>

python312Packages.torchrl
<pre>SKIPPED [1] test/test_trainer.py:1017: torchsnapshot not found
SKIPPED [4] test/test_transforms.py:1566: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1633: Testing R3M on cuda only
SKIPPED [8] test/test_transforms.py:1669: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1718: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1770: no dm_control detected
SKIPPED [2] test/test_transforms.py:8931: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8967: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9064: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9154: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9201: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9385: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9464: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9785: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10169: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10824: no cuda device found
SKIPPED [1] test/test_transforms.py:11500: no dm_control detected
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiaSyncDataCollector] - ValueError: Cannot close a process while it is still running. You should first call join() or terminate().
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiSyncDataCollector] - ValueError: Cannot close a process while it is still running. You should first call join() or terminate().
= 2 failed, 20883 passed, 3004 skipped, 2448 deselected, 82739 warnings in 4963.44s (1:22:43) =</pre>
