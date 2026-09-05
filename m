From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Sat, 05 Sep 2026 06:57:19 +0000
Message-ID: <556047.c5550121883@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5550121883
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 556047`
Commit: [`cf97bcfb6b0b41e227039bc28dd638b3d286664d`](https://github.com/NixOS/nixpkgs/commit/cf97bcfb6b0b41e227039bc28dd638b3d286664d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf97bcfb6b0b41e227039bc28dd638b3d286664d..pull/556047/head))
Merge: [`abf52f3299f78ff5ffdc5868ba53fed0ad46d19e`](https://github.com/NixOS/nixpkgs/commit/abf52f3299f78ff5ffdc5868ba53fed0ad46d19e)

Triggered by @hesprs (190185753)
Logs: https://github.com/hesprs/nixpkgs-review-gha/actions/runs/33943275204/attempts/1

---
### `x86_64-linux`
:white_check_mark: 37 packages built:

- anytype
- atuin-desktop
- balatro-mod-manager
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- context-mode
- convertx
- cyberstrike
- duplicati
- equibop
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- goofcord
- gowebly
- handy
- home-assistant-custom-lovelace-modules.navbar-card
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- opencode-desktop
- surrealist
- swagger-typescript-api
- vimPlugins.kulala-nvim
- windmill

---
### `aarch64-linux`
:x: 1 package failed to build:

- convertx
:white_check_mark: 35 packages built:

- anytype
- atuin-desktop
- balatro-mod-manager
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- context-mode
- duplicati
- equibop
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- goofcord
- gowebly
- handy
- home-assistant-custom-lovelace-modules.navbar-card
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- opencode-desktop
- surrealist
- swagger-typescript-api
- vimPlugins.kulala-nvim
- windmill

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 28 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- context-mode
- duplicati
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- gowebly
- handy
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- opencode-desktop
- swagger-typescript-api
- vimPlugins.kulala-nvim
