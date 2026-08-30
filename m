From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] jitsi-meet: 1.0.8792 -> 1.0.9365
Date: Sun, 30 Aug 2026 20:14:51 +0000
Message-ID: <557515.c5471007595@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515#issuecomment-5471007595
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557515`
Commit: [`f228c5755013c0d8e5659c4fac218de25034ef17`](https://github.com/NixOS/nixpkgs/commit/f228c5755013c0d8e5659c4fac218de25034ef17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f228c5755013c0d8e5659c4fac218de25034ef17..pull/557515/head))
Merge: [`e9f0b1d85361b3f44a080d721690b465e3dbc5a4`](https://github.com/NixOS/nixpkgs/commit/e9f0b1d85361b3f44a080d721690b465e3dbc5a4)

Triggered by @sheeeng (305414)
Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/33331088714/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- jitsi-meet
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 7 packages built:

- element-desktop
- element-web (element-web-unwrapped)
- jibri
- jicofo
- jigasi
- jitsi-meet-prosody
- jitsi-videobridge

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- jitsi-meet
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 7 packages built:

- element-desktop
- element-web (element-web-unwrapped)
- jibri
- jicofo
- jigasi
- jitsi-meet-prosody
- jitsi-videobridge

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- jitsi-meet
:white_check_mark: 2 packages built:

- element-desktop
- element-web (element-web-unwrapped)
