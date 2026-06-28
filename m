From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Sun, 28 Jun 2026 23:32:00 +0000
Message-ID: <527987.c4827745919@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#issuecomment-4827745919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527987`
Commit: `313efb23af8e03983e54fd03722eb9b00300a6e7`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 1 package failed to build:

- frigate

  :white_check_mark: 94 packages built:

- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.array-record
- python313Packages.augmax
- python313Packages.bambi
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.chex
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-control
- python313Packages.dm-haiku
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.equinox
- python313Packages.etils
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.flowmc
- python313Packages.gymnasium
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.lineax
- python313Packages.mlcroissant
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pettingzoo
- python313Packages.pymanopt
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.pyvers
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensordict
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.treescope
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.blackjax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 89 packages built:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.bambi
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.chex
- python313Packages.cleanlab
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-control
- python313Packages.dm-haiku
- python313Packages.edward
- python313Packages.equinox
- python313Packages.etils
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.flowmc
- python313Packages.gymnasium
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.lineax
- python313Packages.mlcroissant
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pettingzoo
- python313Packages.pymanopt
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.pyvers
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensordict
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.treescope
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.blackjax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---
### `aarch64-darwin`

  :white_check_mark: 52 packages built:

- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.blackjax
- python313Packages.chex
- python313Packages.dm-haiku
- python313Packages.equinox
- python313Packages.flowmc
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.lineax
- python313Packages.nifty8
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pymanopt
- python313Packages.pyvers
- python313Packages.scikit-bio
- python313Packages.stable-baselines3
- python313Packages.tensordict
- python313Packages.treescope
- python314Packages.ale-py
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.blackjax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.minari
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scikit-bio
- python314Packages.stable-baselines3
- python314Packages.tensordict
- python314Packages.treescope
