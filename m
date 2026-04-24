From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.jax: 0.9.2 -> 0.10.0
Date: Fri, 24 Apr 2026 07:30:11 +0000
Message-ID: <511567.c4311432726@nixpkgs.nixlore.dev>
In-Reply-To: <511567@nixpkgs.nixlore.dev>
References: <511567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511567#issuecomment-4311432726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511567`
Commit: `3d6866c34c8c27ae1055a74c67d6d0a248b878b7`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 187 packages built:

- frigate
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.cleanlab
- python313Packages.cleanlab.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.funsor
- python313Packages.funsor.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.orbax-export
- python313Packages.orbax-export.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.augmax
- python314Packages.augmax.dist
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.chex
- python314Packages.chex.dist
- python314Packages.dm-haiku
- python314Packages.dm-haiku.dist
- python314Packages.equinox
- python314Packages.equinox.dist
- python314Packages.flaxlib
- python314Packages.flaxlib.dist
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.funsor
- python314Packages.funsor.dist
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jax.dist
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxlib.dist (python314Packages.jaxlib-bin.dist)
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.jmp
- python314Packages.jmp.dist
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist
- python314Packages.optax
- python314Packages.optax.dist
- python314Packages.optax.testsout
- python314Packages.optimistix
- python314Packages.optimistix.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist
- python314Packages.paramax
- python314Packages.paramax.dist
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist
- python314Packages.treescope
- python314Packages.treescope.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
