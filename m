From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] orca-slicer, wxGTK31: remove dependency on libsoup2
Date: Mon, 04 Aug 2025 11:10:26 +0000
Message-ID: <430171.c3150156729@nixpkgs.nixlore.dev>
In-Reply-To: <430171@nixpkgs.nixlore.dev>
References: <430171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430171#issuecomment-3150156729
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430171`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16719468573

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- bambu-studio
- bambu-studio.debug

  :x: 2 packages failed to build:

- super-slicer (super-slicer-latest)
- super-slicer.debug (super-slicer-latest.debug)

  :white_check_mark: 4 packages built:

- gambit-project
- orca-slicer
- orca-slicer.debug
- wxGTK31

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- bambu-studio
- bambu-studio.debug

  :x: 2 packages failed to build:

- super-slicer (super-slicer-latest)
- super-slicer.debug (super-slicer-latest.debug)

  :white_check_mark: 4 packages built:

- gambit-project
- orca-slicer
- orca-slicer.debug
- wxGTK31

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gambit-project
- wxGTK31

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gambit-project
- wxGTK31
