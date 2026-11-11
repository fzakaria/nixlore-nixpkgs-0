From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnome-keyring: 50.0 -> 51.1, enable systemd socket activation
Date: Wed, 11 Nov 2026 21:45:45 +0000
Message-ID: <586703.c6807786274@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703#issuecomment-6807786274
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586703`
Commit: [`48235d3a8c961056678121eee5fa71499727e5d8`](https://github.com/NixOS/nixpkgs/commit/48235d3a8c961056678121eee5fa71499727e5d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48235d3a8c961056678121eee5fa71499727e5d8..pull/586703/head))
Merge: [`22013cfb07e6ea352db6ef6c3f5a3ddf59f27da4`](https://github.com/NixOS/nixpkgs/commit/22013cfb07e6ea352db6ef6c3f5a3ddf59f27da4)

Logs: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/43070660515/attempts/2

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 13 packages built:

- asterisk (asterisk_22, asterisk-lts)
- asterisk_20 (asterisk-stable)
- asterisk_23
- beyond-identity
- asterisk-ldap
- gnome-keyring
- bitwarden-desktop
- github-desktop
- lomiri.lomiri-history-service
- lomiri.lomiri-telephony-service
- lomiri.lomiri
- lomiri.lomiri-session
- pantheon.elementary-session-settings

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- bitwarden-desktop

  :white_check_mark: 11 packages built:

- asterisk (asterisk_22, asterisk-lts)
- asterisk_20 (asterisk-stable)
- asterisk_23
- asterisk-ldap
- gnome-keyring
- lomiri.lomiri-history-service
- github-desktop
- lomiri.lomiri-telephony-service
- lomiri.lomiri
- lomiri.lomiri-session
- pantheon.elementary-session-settings

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
