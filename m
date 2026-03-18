From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: add missing libGL to propagatedBuildInputs
Date: Wed, 18 Mar 2026 12:44:30 +0000
Message-ID: <500777.c4082240601@nixpkgs.nixlore.dev>
In-Reply-To: <500777@nixpkgs.nixlore.dev>
References: <500777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500777#issuecomment-4082240601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500777`
Commit: `32e0cc1880cc60a618ac7dae848857b1c75f2eec`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vmas
- python313Packages.vmas.dist

  :white_check_mark: 13 packages built:

- mujoco
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist
- python314Packages.dm-control
- python314Packages.dm-control.dist
- python314Packages.mujoco
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.mujoco.dist

---
### `aarch64-linux`

  :x: 22 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.vmas
- python313Packages.vmas.dist

  :white_check_mark: 13 packages built:

- mujoco
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist
- python314Packages.dm-control
- python314Packages.dm-control.dist
- python314Packages.mujoco
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.mujoco.dist
