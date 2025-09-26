From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.8.0 -> 2.9.2
Date: Fri, 26 Sep 2025 11:25:57 +0000
Message-ID: <446279.c3338223960@nixpkgs.nixlore.dev>
In-Reply-To: <446279@nixpkgs.nixlore.dev>
References: <446279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446279#issuecomment-3338223960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446279`
Commit: `0fe1419f4e5a53b482f4cc107cfca87350c58dd7`

---
### `x86_64-linux`

  :x: 42 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.units-llnl
- python312Packages.units-llnl.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.islpy
- python313Packages.islpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.units-llnl
- python313Packages.units-llnl.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 214 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calibre
- dolfinx
- exo
- exo.dist
- gemmi (python313Packages.gemmi)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.ducc0
- python312Packages.ducc0.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.fenics-basix
- python312Packages.fenics-basix.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.fenics-ffcx
- python312Packages.fenics-ffcx.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python312Packages.freud
- python312Packages.freud.dist
- python312Packages.gemmi
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.hist
- python312Packages.hist.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.meeko
- python312Packages.meeko.dist
- python312Packages.mim-solvers
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mistral-common
- python312Packages.mistral-common.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.nanoeigenpy
- python312Packages.nanoeigenpy.dev
- python312Packages.nanoeigenpy.doc
- python312Packages.nifty8
- python312Packages.nifty8.dist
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
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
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
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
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
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.boost-histogram
- python313Packages.boost-histogram.dist
- python313Packages.ducc0
- python313Packages.ducc0.dist
- python313Packages.fenics-basix
- python313Packages.fenics-basix.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.freud
- python313Packages.freud.dist
- python313Packages.hist
- python313Packages.hist.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.meeko
- python313Packages.meeko.dist
- python313Packages.mim-solvers
- python313Packages.mistral-common
- python313Packages.mistral-common.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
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
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- supergee
- unbook
- voicevox
- voicevox-engine
- voicevox-engine.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play								play
playlist							playlist
plexupdate							plexupdate
random								random
replace							      &lt;
replaygain							replaygain
rewrite								rewrite
scrub								scrub
smartplaylist							smartplaylist
sonosupdate							sonosupdate
spotify								spotify
subsonicplaylist						subsonicplaylist
subsonicupdate							subsonicupdate
substitute							substitute
the								the
thumbnails							thumbnails
types								types
unimported							unimported
web								web
zero								zero</pre>

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python312Packages.islpy
<pre>-- Configuring done (1.1s)
CMake Error at /nix/store/yrf7qbfd9zmscdsf0dfl12vpr88d1y8s-python3.12-nanobind-2.9.2/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/yrf7qbfd9zmscdsf0dfl12vpr88d1y8s-python3.12-nanobind-2.9.2/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python312Packages.units-llnl
<pre>-- Detecting CXX compile features - done
-- setting up for GNU on Linux-6.12.47
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Configuring done (1.3s)
-- Generating done (0.0s)
-- Build files have been written to: /build/source/build/cp312-abi3-linux_x86_64
*** Building project with Ninja...
ninja: error: unknown target &#x27;units_llnl_ext&#x27;

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.islpy
<pre>-- Configuring done (0.5s)
CMake Error at /nix/store/x3bzrqzn85qyqfb6pvsihzqam8wp2wcm-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  Cannot find source file:

    isl/isl_schedule.c
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Error at /nix/store/x3bzrqzn85qyqfb6pvsihzqam8wp2wcm-python3.13-nanobind-2.9.2/lib/python3.13/site-packages/nanobind/cmake/nanobind-config.cmake:336 (add_library):
  No SOURCES given to target: _isl
Call Stack (most recent call first):
  CMakeLists.txt:185 (nanobind_add_module)

CMake Generate step failed.  Build files cannot be regenerated correctly.

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.units-llnl
<pre>-- Detecting CXX compile features - done
-- setting up for GNU on Linux-6.12.47
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Configuring done (0.8s)
-- Generating done (0.0s)
-- Build files have been written to: /build/source/build/cp312-abi3-linux_x86_64
*** Building project with Ninja...
ninja: error: unknown target &#x27;units_llnl_ext&#x27;

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
