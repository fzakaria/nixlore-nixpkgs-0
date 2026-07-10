From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kivy-garden: unbreak
Date: Fri, 10 Jul 2026 21:57:08 +0000
Message-ID: <540521.c4939852207@nixpkgs.nixlore.dev>
In-Reply-To: <540521@nixpkgs.nixlore.dev>
References: <540521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540521#issuecomment-4939852207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540521`
Commit: [`6afe145494e34b222281b14de32705d849efd0a5`](https://github.com/NixOS/nixpkgs/commit/6afe145494e34b222281b14de32705d849efd0a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6afe145494e34b222281b14de32705d849efd0a5..pull/540521/head))
Merge: [`40546958a78aff517891750568032ba3ac9dfd18`](https://github.com/NixOS/nixpkgs/commit/40546958a78aff517891750568032ba3ac9dfd18)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/29125797949/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nsz (python314Packages.nsz)
- python313Packages.kivy
- python313Packages.kivy-garden
- python313Packages.nsz
- python314Packages.kivy
- python314Packages.kivy-garden
- sideband

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- nsz (python314Packages.nsz)
- python313Packages.kivy
- python313Packages.kivy-garden
- python313Packages.nsz
- python314Packages.kivy
- python314Packages.kivy-garden
- sideband

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- nsz (python314Packages.nsz)
- python313Packages.kivy
- python313Packages.nsz
- python314Packages.kivy
- sideband

  :white_check_mark: 2 packages built:

- python313Packages.kivy-garden
- python314Packages.kivy-garden
