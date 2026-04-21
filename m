From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.jax: 0.9.2 -> 0.10.0
Date: Tue, 21 Apr 2026 17:02:16 +0000
Message-ID: <511567.c4290387566@nixpkgs.nixlore.dev>
In-Reply-To: <511567@nixpkgs.nixlore.dev>
References: <511567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511567#issuecomment-4290387566
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511567`
Commit: `b7611bcedbf5fb9958a3f9e32d2328c41c85a7e0`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 183 packages built:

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
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.optimistix
- python314Packages.optimistix.dist

  :white_check_mark: 169 packages built:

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
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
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
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist
- python314Packages.optax
- python314Packages.optax.dist
- python314Packages.optax.testsout
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist
- python314Packages.paramax
- python314Packages.paramax.dist
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist
- python314Packages.treescope
- python314Packages.treescope.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.funsor
- python313Packages.funsor.dist
- python314Packages.funsor
- python314Packages.funsor.dist

---
### `aarch64-darwin`

  :white_check_mark: 104 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.funsor
- python313Packages.funsor.dist
- python313Packages.jax
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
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
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.treescope
- python313Packages.treescope.dist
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
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.funsor
- python314Packages.funsor.dist
- python314Packages.jax
- python314Packages.jax.dist
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxlib.dist (python314Packages.jaxlib-bin.dist)
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.jmp
- python314Packages.jmp.dist
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.minari
- python314Packages.minari.dist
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
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-linux`

vllm
<pre>/bin/python3.13&#x27;, &#x27;-DVLLM_PYTHON_PATH=/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/site-packages:/nix/store/83fg8010nrh29dihrd6rbyaaambfsnf0-python3.13-wheel-0.46.1/lib/python3.13/site-packages:/nix/store/3b1wb33pi5bxdks5acr2a3h7bzic3py0-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/v61d2dsam178hxm9n988vgs1z1vm6nqg-python3.13-installer-0.7.0/lib/python3.13/site-packages:/nix/store/diqn19xcmv2asczp6cd7c7dkv814ns9p-python3.13-cmake-4.1.2/lib/python3.13/site-packages:/nix/store/lsv6203d7ipaagy67g3nbvvn9apikwh5-python3.13-protobuf-7.34.0/lib/python3.13/site-packages:/nix/store/m5pcggas3k136avj8xb9yhzkg1zrwsbn-python3.13-typing-extensions-4.15.0/lib/python3.13/site-packages:/nix/store/yvyv8vv0f52xg1zyqi1m8mpxglgp4dkj-python3.13-grpcio-1.78.0/lib/python3.13/site-packages:/nix/store/fjd5js1p4z44flyi9c59a6vrl0qsk1cp-python3.13-setuptools-80.10.1/lib/python3.13/site-packages:/nix/store/7116rv6h6hmz08429z9l7pb7x6fvw8sb-python3.13-grpcio-tools-1.78.0/lib/python3.13/site-packages:/nix/store/y7vq12q4fljjamc39pfv83j5xj29rprz-python3.13-jinja2-3.1.6/lib/python3.13/site-packages:/nix/store/mznm0jdcad3cbkkdbd31fvk147sviiqr-python3.13-markupsafe-3.0.3/lib/python3.13/site-packages:/nix/store/w6vyqvzvkagxd6zyfifgic3va80aqxq0-python3.13-ninja-1.13.2/lib/python3.13/site-packages:/nix/store/a0ffymds5w97pcir0rzvlbnaavpxjfkv-python3.13-setuptools-scm-9.2.2/lib/python3.13/site-packages:/nix/store/bvkxxljx8vnfjz54605dyix8fg5kpn4y-python3.13-astunparse-1.6.3/lib/python3.13/site-packages:/nix/store/3xm286v7d8433bf3dmcg00lf6fn4drqy-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/alzdx31x91nc3y5bnb5zxy7rv7f9r8sd-python3.13-expecttest-0.3.0/lib/python3.13/site-packages:/nix/store/2n6q9dswbqknamqiqf8fmdihr6ny9050-python3.13-filelock-3.20.3/lib/python3.13/site-packages:/nix/store/50iify42ap7iwb1681algcfgw1y0xigi-python3.13-fsspec-2026.1.0/lib/python3.13/site-packages:/nix/store/bmvljghibqnaw3acz9as712szzpxw6il-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages:/nix/store/hh3164gn45arniiq0wdv1qxf7f0bxalh-python3.13-attrs-25.4.0/lib/python3.13/site-packages:/nix/store/7h6fzllk0p6kjic1hrdj3jh5p804p6hd-python3.13-sortedcontainers-2.4.0/lib/python3.13/site-packages:/nix/store/fny3yn8dwd3m9j89f11r6a35nbn3m2j3-python3.13-networkx-3.6.1/lib/python3.13/site-packages:/nix/store/n1hpzy8fp76y8n643hc3s98xnfmhmlr8-python3.13-psutil-7.2.1/lib/python3.13/site-packages:/nix/store/2vk12grbja9kgal0d4wx0z163pn5g6rj-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages:/nix/store/s8mjykmxhnahk83nr9mww6ybp9g7wwj5-python3.13-requests-2.32.5/lib/python3.13/site-packages:/nix/store/xksisvgjx0y6v75mq10ijy9xp3yl3kh7-python3.13-certifi-2026.01.04/lib/python3.13/site-packages:/nix/store/283b7p3dw2cq45wsvsdfmgkxhz22hcjn-python3.13-charset-normalizer-3.4.4/lib/python3.13/site-packages:/nix/store/62rb271fbnzc8a0j8sk5kp08qy8gl66k-python3.13-idna-3.11/lib/python3.13/site-packages:/nix/store/8xz711h7gfc7152an6s5q138wg4vzvlp-python3.13-urllib3-2.6.3/lib/python3.13/site-packages:/nix/store/88zzfnlrabjbi8spphxjcik9dbd8dlz8-python3.13-sympy-1.14.0/lib/python3.13/site-packages:/nix/store/1v4b940434k875asm5a1h9wcpb6ls01z-python3.13-mpmath-1.3.0/lib/python3.13/site-packages:/nix/store/lp40x0d4vqh1ym1w33h66382pg0vsnj6-python3.13-types-dataclasses-0.6.6/lib/python3.13/site-packages:/nix/store/4jyxjsw0pg43pn6rh1f1h0rgglvi4spl-python3.13-pillow-12.1.1/lib/python3.13/site-packages:/nix/store/zfygf97hqrswq5kkggffjjs91j0gilj5-python3.13-tensorboard-2.20.0/lib/python3.13/site-packages:/nix/store/17cdmjxbd1mdmifgqji1zhfxdzf2dcbg-python3.13-absl-py-2.3.1/lib/python3.13/site-packages:/nix/store/2v9lmx7i3vr23y9y6922wvab6ykmznvx-python3.13-markdown-3.10.2/lib/python3.13/site-packages:/nix/store/crfqkslv3jlla8wff130la2fjim01ld9-python3.13-numpy-2.4.2/lib/python3.13/site-packages:/nix/store/yjcxgc0m5hp470kliqf0yabdxba0h9m3-python3.13-tensorboard-data-server-0.7.2/lib/python3.13/site-packages:/nix/store/4yimmis812r5myd8412lyf8rcs4y3g5q-python3.13-werkzeug-3.1.6/lib/python3.13/site-packages:/nix/store/36ci0rm24wpbxg0kvv90nf6fx2c9p6qw-python3.13-standard-imghdr-3.13.0/lib/python3.13/site-packages:/nix/store/8db6ajvm4bjjlld0rpdwxflzc4y6a57g-python3.13-pybind11-3.0.1/lib/python3.13/site-packages:/nix/store/vpmgvy3qrj04y7hr7sj2nwkmqrj2bwf4-python3.13-triton-3.6.0/lib/python3.13/site-packages:/nix/store/ls1q77702lr18891k4f4b77bbv4riyvk-python3.13-torch-2.11.0/lib/python3.13/site-packages:/nix/store/6n9glqadp4ad1v98x359b7kfc502489g-python3.13-cffi-2.0.0/lib/python3.13/site-packages:/nix/store/bmflhr5pj0gg1r2vrbm7qzpjimzj8xp6-python3.13-pycparser-3.00/lib/python3.13/site-packages:/nix/store/cp3a84ck7hfs5qg6rhq3i0p50j2xzmjx-python3.13-aioprometheus-unstable-2023-03-14/lib/python3.13/site-packages:/nix/store/zzwzsrwawn16b7a3if83ms9i8hd391ql-python3.13-orjson-3.11.5/lib/python3.13/site-packages:/nix/store/2ggj83jfr84d4p2anqz92zd6nvfwc427-python3.13-quantile-python-1.1/lib/python3.13/site-packages:/nix/store/v7w8r9l29ab4wkf8lwpkvvyrs3v1cz3y-python3.13-anthropic-0.94.0/lib/python3.13/site-packages:/nix/store/4kfdxd7w2lbnwwdms3m49kdrip9yi1jm-python3.13-anyio-4.12.1/lib/python3.13/site-packages:/nix/store/vr9kaqqf1a6r9c9b3qnj514wblsldc3m-python3.13-distro-1.9.0/lib/python3.13/site-packages:/nix/store/6mzrvg70rxq885c62z4jf9fxs3zh1l9v-python3.13-docstring-parser-0.17.0/lib/python3.13/site-packages:/nix/store/y1njynxbbmsr7cpbn9hfvkf00sxkbvps-python3.13-httpx-0.28.1/lib/python3.13/site-packages:/nix/store/7a4jgl6m16j1i3c8iv2j1lksblr2r2dl-python3.13-httpcore-1.0.9/lib/python3.13/site-packages:/nix/store/mhahf0wa8bwqjlnbpnc9wv0ban1x2m2d-python3.13-h11-0.16.0/lib/python3.13/site-packages:/nix/store/m98wgy9w43mkb9pkcm808bdm2nv833ig-python3.13-jiter-0.12.0/lib/python3.13/site-packages:/nix/store/2sh17bkdn3vd6hjld0agfyr9pvppbk8k-python3.13-pydantic-2.12.5/lib/python3.13/site-packages:/nix/store/h73gzkwblph3s3sj1j7lg7fy99xicf1i-python3.13-annotated-types-0.7.0/lib/python3.13/site-packages:/nix/store/5zy9kdvv8ck06xmw3fvnhm82wkcan4mi-python3.13-pydantic-core-2.41.5/lib/python3.13/site-packages:/nix/store/11mcvn18slr5d375qziknkw0mvlkqvl9-python3.13-typing-inspection-0.4.2/lib/python3.13/site-packages:/nix/store/9cw086hmav66jwnx1s3hl74bvd7mgr6h-python3.13-sniffio-1.3.1/lib/python3.13/site-packages:/nix/store/qcwvd09m7n3dlv0vsnlw5i9i4rsiya77-python3.13-bitsandbytes-0.49.2/lib/python3.13/site-packages:/nix/store/a12khdy18hbrwk5kjrrl58sm440b4hkm-python3.13-scipy-1.17.1/lib/python3.13/site-packages:/nix/store/73qvirs9q1ymak5chj26z2wnbpahlp88-python3.13-trove-classifiers-2026.1.14.14/lib/python3.13/site-packages:/nix/store/qwngdg3flkm17bjd1ydzby76xkycndnf-python3.13-blake3-1.0.8/lib/python3.13/site-packages:/nix/store/f5bj2zzlbdv5ja4ahmadrpysbww5kwbv-python3.13-cachetools-6.2.4/lib/python3.13/site-packages:/nix/store/14q9sdnicxfbgkjgfhbb7ki40h5zmgn4-python3.13-cbor2-5.8.0/lib/python3.13/site-packages:/nix/store/4jjdzfabh9qj9dxaham6va2j80zsvhg2-python3.13-compressed-tensors-0.15.0.1/lib/python3.13/site-packages:/nix/store/9b5983h43dkj6l1724gvimkzshdn0n8z-python3.13-frozendict-2.4.7/lib/python3.13/site-packages:/nix/store/inji7mlhlvh6rxmk7z78hx0h2j9d62ac-python3.13-loguru-0.7.3/lib/python3.13/site-packages:/nix/store/gfpl9fmya8m8k0dmyplrlkjsya6vkbq5-python3.13-transformers-5.5.4/lib/python3.13/site-packages:/nix/store/sbhl7f8hxsk04112vjdcda3075yj197v-python3.13-huggingface-hub-1.10.2/lib/python3.13/site-packages:/nix/store/ig1p9vzp0960d6za08r918gjp1hdif23-python3.13-hf-xet-1.4.3/lib/python3.13/site-packages:/nix/store/80f4hnfqmfkn6rillfgpqf2c3jgl5i10-python3.13-tqdm-4.67.1/lib/python3.13/site-packages:/nix/store/0abzf4k988ryzy5mglinp99bz8f9gfnc-python3.13-typer-0.24.0/lib/python3.13/site-packages:/nix/store/d3x3labrckm85mqvsd8nzsqv20y0dji6-python3.13-annotated-doc-0.0.4/lib/python3.13/site-packages:/nix/store/58szw0p3i10nicrmip2h1zv2syv14csz-python3.13-click-8.3.1/lib/python3.13/site-packages:/nix/store/x04c8m9k5bkl805ffq16nck5dp5glnw4-python3.13-rich-14.3.3/lib/python3.13/site-packages:/nix/store/h157s4i3fcn3mgghp8nvpj4zj7rc2czb-python3.13-markdown-it-py-4.0.0/lib/python3.13/site-packages:/nix/store/z4kq0yp27wsn33jjlkzr84zddrs1izyh-python3.13-mdurl-0.1.2/lib/python3.13/site-packages:/nix/store/g1qbidyq42k985jckf6lvr2dbpl8ac8p-python3.13-pygments-2.19.2/lib/python3.13/site-packages:/nix/store/i06gr3dv2dml63i793iplvwvkp2l8bjk-python3.13-shellingham-1.5.4/lib/python3.13/site-packages:/nix/store/2ppjj4w42z7h94s0y6s0wigbkxxf01f1-python3.13-regex-2026.2.19/lib/python3.13/site-packages:/nix/store/9yynpx0vr8b67fdpn47rnsp2lkyy6fjy-python3.13-safetensors-0.7.0/lib/python3.13/site-packages:/nix/store/1vx9mp1dwr3zc3ghs35sd5wdlh8frl8h-python3.13-tokenizers-0.22.2/lib/python3.13/site-packages:/nix/store/mb15qjji6qjw3axdlfpsbpr28asalwwi-python3.13-depyf-0.20.0/lib/python3.13/site-packages:/nix/store/wr4vk2qqbwpmsx2vjaq066nwshczhvj6-python3.13-astor-0.8.1-unstable-2024-03-30/lib/python3.13/site-packages:/nix/store/fj9xa291swz4sqn80x7xzjfabbazj16v-python3.13-dill-0.4.1/lib/python3.13/site-packages:/nix/store/l4qgkq6snmnbkqbylnlv8whbf8lf34hj-python3.13-einops-0.8.1/lib/python3.13/site-packages:/nix/store/10igliqgvy752yqhswqcbgy16nmpvfy2-python3.13-fastapi-0.128.0/lib/python3.13/site-packages:/nix/store/c9vw014h5ijdj99zygz10mcswms1s32r-python3.13-starlette-0.52.1/lib/python3.13/site-packages:/nix/store/mivg7kfnp5m705wc119hyr7ycirddqas-python3.13-gguf-8799/lib/python3.13/site-packages:/nix/store/m71n72vdgairddmkwsva62f14ld85gkh-python3.13-grpcio-reflection-1.78.0/lib/python3.13/site-packages:/nix/store/p404isk3hi67xvyrfrqb7l3wzxkzkd0w-python3.13-ijson-3.5.0/lib/python3.13/site-packages:/nix/store/vaz9r31dyvxvqdbi0xfcabgimi2v2cgi-python3.13-importlib-metadata-8.7.1/lib/python3.13/site-packages:/nix/store/wsbv8p4bgm41hsbiqwaarv13zwbw2jqb-python3.13-toml-0.10.2/lib/python3.13/site-packages:/nix/store/20azcig0fkv0sbawysmlsv9zapiby62i-python3.13-zipp-3.23.1/lib/python3.13/site-packages:/nix/store/xd00qxpcw2bvvlyk95k6m7b7sn9xi0r7-python3.13-llguidance-1.7.2/lib/python3.13/site-packages:/nix/store/pa29b5vbl677n914vfiv1crp1rvwgipj-python3.13-lm-format-enforcer-0.11.3/lib/python3.13/site-packages:/nix/store/1143q6j63d6xfgr40dbp204vig24bxmz-python3.13-interegular-0.3.3/lib/python3.13/site-packages:/nix/store/d8f4zhv6g20kh3ri2zj9mhlnmwldw8a3-python3.13-mcp-1.26.0/lib/python3.13/site-packages:/nix/store/dxc3iq763y2nriwjnnd448hj8by0p9q2-python3.13-httpx-sse-0.4.3/lib/python3.13/site-packages:/nix/store/n03d248x1n1259aky3b3gaiby6cyv46y-python3.13-jsonschema-4.26.0/lib/python3.13/site-packages:/nix/store/7322gfi6v3z5z7n2w2yasrmnzbdh8w31-python3.13-jsonpath-ng-1.7.0/lib/python3.13/site-packages:/nix/store/znbgx090d3gkpdhsmdkcna12mznszg7l-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/ynm7fqahkmwlxz5pwifjllpbp8nmy317-python3.13-jsonschema-specifications-2025.9.1/lib/python3.13/site-packages:/nix/store/93zw61r406fqzcgyhkngfkhvvkl3qa1v-python3.13-referencing-0.37.0/lib/python3.13/site-packages:/nix/store/zbzd1y6bhsvx0n1a44rfnlpfqd1j8nx2-python3.13-rpds-py-0.30.0/lib/python3.13/site-packages:/nix/store/cyfnsypa9fjjhy65vai428g4krd8laj4-python3.13-pydantic-settings-2.12.0/lib/python3.13/site-packages:/nix/store/kxm4p6ljksa9dzsh8vgr56j6r8pvwnin-python3.13-python-dotenv-1.2.1/lib/python3.13/site-packages:/nix/store/w00rn7f11w0b63b6r749rsdg9zzxqr48-python3.13-pyjwt-2.11.0/lib/python3.13/site-packages:/nix/store/z1w6d6iyws2y3pv62p2g7cnv01jpkhbq-python3.13-python-multipart-0.0.21/lib/python3.13/site-packages:/nix/store/0y08v5vcgp1ning7br1c62c0lvyjlk9v-python3.13-sse-starlette-3.2.0/lib/python3.13/site-packages:/nix/store/r9x38zcfrl3jxyh43y7531q4b8qbyhv0-python3.13-uvicorn-0.40.0/lib/python3.13/site-packages:/nix/store/51hbx093vzz3b5kqkz1gsvq08b37da16-python3.13-mistral-common-1.8.8/lib/python3.13/site-packages:/nix/store/szzzlgcxa5dgjy2ys657ghjl9shdmpkq-python3.13-opencv-python-headless-4.13.0/lib/python3.13/site-packages:/nix/store/5achm800hlv289ybng8ab97r8xdqj0kf-opencv-4.13.0/lib/python3.13/site-packages:/nix/store/nflkxq01215cq2hiy4hyjsp3g253ix3r-python3.13-pydantic-extra-types-2.11.0/lib/python3.13/site-packages:/nix/store/r67kc6vdha0h4sfjalikcqsc3vam5kvx-python3.13-sentencepiece-0.2.1/lib/python3.13/site-packages:/nix/store/f1ai6lk648vswymr653a1q6rk0ivf5zw-python3.13-tiktoken-0.12.0/lib/python3.13/site-packages:/nix/store/z62kzyxa2afsf8r14y843nh4gl4ln311-python3.13-blobfile-3.1.0/lib/python3.13/site-packages:/nix/store/5l4g68xdmsqy5vdjnlafdh8hsp17ff01-python3.13-pycryptodomex-3.23.0/lib/python3.13/site-packages:/nix/store/j8qyvpq656vj85pwdcvn18zvl7a7yvc0-python3.13-lxml-6.0.2/lib/python3.13/site-packages:/nix/store/gw09by4qqk6llqnv832wn4ivsayk6hd2-python3.13-model-hosting-container-standards-0.1.14/lib/python3.13/site-packages:/nix/store/10izdcr8vhwxnhcq7gqz084znn70n29x-python3.13-jmespath-1.0.1/lib/python3.13/site-packages:/nix/store/6w00gwkjjj47j3ddilr35hma8z3jmnh2-python3.13-supervisor-4.3.0/lib/python3.13/site-packages:/nix/store/hyzxq2v98yzx5sx291jcpcpcfw2jg8l4-python3.13-msgspec-0.20.0/lib/python3.13/site-packages:/nix/store/x0d6fi74l6j65gwklpcswzyfyznhi6il-python3.13-numba-0.63.1/lib/python3.13/site-packages:/nix/store/v77m6iypkjsr8msnn0wg4hjxr2av5xcz-python3.13-llvmlite-0.46.0/lib/python3.13/site-packages:/nix/store/jvbqscs2gb8vvd1w5nrcvr6255ymbr3d-python3.13-openai-2.29.0/lib/python3.13/site-packages:/nix/store/mxiic1yks9ld0k1rqg0cix27s31bymr8-python3.13-aiohttp-3.13.3/lib/python3.13/site-packages:/nix/store/3bplp57h85rnmmvh6ysahsld3dnh9rvz-python3.13-aiohappyeyeballs-2.6.1/lib/python3.13/site-packages:/nix/store/nggkkx0v9kj0ami4xkfz345cdrbqaaz9-python3.13-aiosignal-1.4.0/lib/python3.13/site-packages:/nix/store/jdm1m36id090f9r5h3ag9vh16v6rc6yd-python3.13-frozenlist-1.8.0/lib/python3.13/site-packages:/nix/store/9ywsyplf9igbpx0mvxa7s4z7x98bbfap-python3.13-multidict-6.7.1/lib/python3.13/site-packages:/nix/store/7imqcmig7sv3lp10q1i9r85yxx25dmsj-python3.13-propcache-0.4.1/lib/python3.13/site-packages:/nix/store/g5cc6db5fj61b0i9y7pw3k29fd7sn6ys-python3.13-yarl-1.23.0/lib/python3.13/site-packages:/nix/store/zn8317mkyigi9skzf42fy78p69lfgdq9-python3.13-aiodns-4.0.0/lib/python3.13/site-packages:/nix/store/x344rcvqxyl54wk5mng59hfrx1im4vig-python3.13-pycares-5.0.1/lib/python3.13/site-packages:/nix/store/rxa50vqdi74i0l6rbfy0smrqsrkvmmh1-python3.13-brotli-1.2.0/lib/python3.13/site-packages:/nix/store/xw6b8z7ymnkbc3fc688h9s3i3di0ldjf-python3.13-backports-zstd-1.3.0/lib/python3.13/site-packages:/nix/store/i016jbnlk209lsln5id7y5hyfdzanar1-python3.13-httpx-aiohttp-0.1.12/lib/python3.13/site-packages:/nix/store/iz49qyqsqyshwp8bsnkzqp4i5ppwyw3n-python3.13-websockets-16.0/lib/python3.13/site-packages:/nix/store/p0k4cvc8ah3daqa0gm6krv1ywc8iv1ly-python3.13-sounddevice-0.5.3/lib/python3.13/site-packages:/nix/store/smky4vf9mqq347sim9hndjilm3i9plp6-python3.13-openai-harmony-0.0.8/lib/python3.13/site-packages:/nix/store/7hhzachwp2125nbwwl80lb0r8rlvwasf-python3.13-opentelemetry-api-1.34.0/lib/python3.13/site-packages:/nix/store/01qknkwzxzi1rh0dwrfiganjxzhapjy8-python3.13-deprecated-1.3.1/lib/python3.13/site-packages:/nix/store/hfygb43mnhfpgkfkpgxx18ik8f0piz1c-python3.13-wrapt-1.17.2/lib/python3.13/site-packages:/nix/store/2y4i57crggygqv73spbf030lr1b8y0sk-python3.13-opentelemetry-exporter-otlp-1.34.0/lib/python3.13/site-packages:/nix/store/3hv95sjmx4r1shclxqikzp0qpp63bf20-python3.13-opentelemetry-exporter-otlp-proto-grpc-1.34.0/lib/python3.13/site-packages:/nix/store/p4mzkkvycaszmcsgq0ccyzirgdc8d1r5-python3.13-googleapis-common-protos-1.73.0/lib/python3.13/site-packages:/nix/store/yqs9nxpppf2zf2nc3gw77aqfkch3zkjf-python3.13-opentelemetry-exporter-otlp-proto-common-1.34.0/lib/python3.13/site-packages:/nix/store/hxily3xhbwax5nc82nkz4vgpvxwykgdg-python3.13-opentelemetry-proto-1.34.0/lib/python3.13/site-packages:/nix/store/98xwjf9vhv5qah4dm7xlw7p62bc2qj3p-python3.13-opentelemetry-exporter-otlp-proto-http-1.34.0/lib/python3.13/site-packages:/nix/store/xzr668g8vpad1iigyjrfd2njg4477l0p-python3.13-opentelemetry-sdk-1.34.0/lib/python3.13/site-packages:/nix/store/p29ldsvwrhq7bwhb6j5316095vjmi4p6-python3.13-opentelemetry-semantic-conventions-0.55b0/lib/python3.13/site-packages:/nix/store/l73yqvgkib8acnwlygxb6kkcpfih9riq-python3.13-outlines-1.2.12/lib/python3.13/site-packages:/nix/store/7cwjl6awpn16kfz9zzfcdnvmw5qy4xnc-python3.13-cloudpickle-3.1.2/lib/python3.13/site-packages:/nix/store/9gky6hggakxx9p4awm4jgx7df6pp8gl8-python3.13-datasets-4.5.0/lib/python3.13/site-packages:/nix/store/hl2pfiyg9wgyqym810jcqby0mqf8rjk3-python3.13-multiprocess-0.70.19/lib/python3.13/site-packages:/nix/store/7n2126n92956309x5ahyn1r6lgh7qkqc-python3.13-pandas-2.3.3/lib/python3.13/site-packages:/nix/store/q6w1r871xs80v8nk82ld0csm7ixzhr7l-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/krm1m7vgw8ad25zq8m3mzsl0mfh49yn8-python3.13-pytz-2026.1.post1/lib/python3.13/site-packages:/nix/store/6fq0kwxc8cyzzpp1hgzwk8d6qi6j39n1-python3.13-tzdata-2025.3/lib/python3.13/site-packages:/nix/store/gyhjf171y1i9lyji0xnxp5agygh92nny-python3.13-pyarrow-23.0.0/lib/python3.13/site-packages:/nix/store/r1ahh4l3vjkpq443vndc5hqr170j1rrm-python3.13-xxhash-3.6.0/lib/python3.13/site-packages:/nix/store/y536r84mjh5bgrrqxah27v5ihp52qqa0-python3.13-diskcache-5.6.3/lib/python3.13/site-packages:/nix/store/2nzrlgk82yb9qrgvg39cscwc0w4pkdh1-python3.13-genson-1.3.0/lib/python3.13/site-packages:/nix/store/0p7xgp82ich9sy1pv2rmj2z5r5rb2bmp-python3.13-lark-1.3.1/lib/python3.13/site-packages:/nix/store/c8m53gx6zv0s7blmlg0035ijddy6265m-python3.13-nest-asyncio-1.6.0/lib/python3.13/site-packages:/nix/store/cbkd2q61yqhmd1fzb5hj15ikl31fi7p1-python3.13-outlines-core-0.2.14/lib/python3.13/site-packages:/nix/store/3fdb7nwl62cqf2hpp1k3glxixl4kjjkb-python3.13-pycountry-26.2.16/lib/python3.13/site-packages:/nix/store/5gkjinnfmdxaa9x7z05fji4px93b8gd0-python3.13-partial-json-parser-0.2.1.1.post7/lib/python3.13/site-packages:/nix/store/ja972wbfgw062pdkdd8aiqk175p6162m-python3.13-prometheus-fastapi-instrumentator-7.1.0/lib/python3.13/site-packages:/nix/store/67991l3k9sip7safvmfxjw83zxzqd63c-python3.13-prometheus-client-0.24.1/lib/python3.13/site-packages:/nix/store/5s6cp3nn7m5lsg9ww5kfyp702m1wkhbj-python3.13-asgiref-3.11.0/lib/python3.13/site-packages:/nix/store/f56144s4mz6c6bq3zvvd06n6l2mjs53n-python3.13-py-cpuinfo-9.0.0-unstable-2022-11-20/lib/python3.13/site-packages:/nix/store/83br49kd5866v86mbhajw5znahspwxam-python3.13-pybase64-1.4.3/lib/python3.13/site-packages:/nix/store/fhkssmj5jwsiw0nd2iqyidpgp00g4rzc-python3.13-python-json-logger-4.0.0/lib/python3.13/site-packages:/nix/store/8hqy47455zxv9n16s0f3qxc2490r5d8y-python3.13-pyzmq-27.1.0/lib/python3.13/site-packages:/nix/store/lrrxg9a9wr0h14mb42znr10ix4y79ldf-python3.13-ray-2.55.0/lib/python3.13/site-packages:/nix/store/v4jdwy8d60m854rc6qav2k4ifd8h4n5c-python3.13-msgpack-1.1.2/lib/python3.13/site-packages:/nix/store/7cpsp1kcvhma5k9dc548n0hrf5935fcv-python3.13-setproctitle-1.3.7/lib/python3.13/site-packages:/nix/store/69dwldljwd3idrcpf6p6i0xchimvxa0i-python3.13-torchaudio-2.11.0/lib/python3.13/site-packages:/nix/store/lhp4kxnpnnpjd2s94slbjgki22pxxqkg-python3.13-torchcodec-0.11.1/lib/python3.13/site-packages:/nix/store/0m20zc7ziqr02k2crcmm536mpx4b4hb4-python3.13-torchvision-0.26.0/lib/python3.13/site-packages:/nix/store/19mvvsz7w1igz7w7y8rbkv9p2h5bk3xs-python3.13-xformers-0.0.35/lib/python3.13/site-packages:/nix/store/h6hjrjclfkzglfc56p5jiidxy72hidrn-python3.13-xgrammar-0.1.33/lib/python3.13/site-packages:/nix/store/a1jq21gnfd4v1sf9ff5bmni09ldrbszm-python3.13-httptools-0.7.1/lib/python3.13/site-packages:/nix/store/h1q9l27y1plwsgbk4cfvnws1hrkcxr1n-python3.13-uvloop-0.22.1/lib/python3.13/site-packages:/nix/store/xyl69rl3ghprqp59dvmf0527prbcjibv-python3.13-watchfiles-1.1.1/lib/python3.13/site-packages:/nix/store/xjyyydp5ly97khf05ps2dh2my02dfi9h-python3.13-py-libnuma-1.2/lib/python3.13/site-packages:/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python313.zip:/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13:/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/lib-dynload:/nix/store/fjd5js1p4z44flyi9c59a6vrl0qsk1cp-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_vendor:/nix/store/7116rv6h6hmz08429z9l7pb7x6fvw8sb-python3.13-grpcio-tools-1.78.0/lib/python3.13/site-packages/grpc_tools/_proto&#x27;, &#x27;-DFETCHCONTENT_BASE_DIR=/build/source/.deps&#x27;, &#x27;-DCMAKE_JOB_POOL_COMPILE:STRING=compile&#x27;, &#x27;-DCMAKE_JOB_POOLS:STRING=compile=20&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.lineax
<pre>E                       equinox.EquinoxRuntimeError: Condition number of A seems to be larger than `conlim`.
E
E                       -------------------
E
E                       An error occurred during the runtime of your JAX program.
E
E                       1) Setting the environment variable `EQX_ON_ERROR=breakpoint` is usually the most useful
E                       way to debug such errors. This can be interacted with using most of the usual commands
E                       for the Python debugger: `u` and `d` to move up and down frames, the name of a variable
E                       to print its value, etc.
E
E                       2) You may also like to try setting `JAX_DISABLE_JIT=1`. This will mean that you can
E                       (mostly) inspect the state of your program as if it was normal Python.
E
E                       3) See `https://docs.kidger.site/equinox/api/debug/` for more suggestions.

tests/test_vmap_jvp.py:129: EquinoxRuntimeError
=========================== short test summary info ============================
FAILED tests/test_vmap_jvp.py::test_vmap_jvp[float64-construct_singular_matrix-False-make_jac_operator-solver17-tags17-True] - EquinoxRuntimeError: Above is the stack outside of JIT. Below is the stack ...
================== 1 failed, 335 passed in 1218.23s (0:20:18) ==================</pre>
