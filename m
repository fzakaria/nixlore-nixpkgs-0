From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnome-keyring: 50.0 -> 51.1, enable systemd socket activation
Date: Wed, 11 Nov 2026 13:48:32 +0000
Message-ID: <586703.c6797569906@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703#issuecomment-6797569906
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586703`
Commit: [`3cd90f5c1d98492f9fbcf5acf52c39d4ef548f07`](https://github.com/NixOS/nixpkgs/commit/3cd90f5c1d98492f9fbcf5acf52c39d4ef548f07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cd90f5c1d98492f9fbcf5acf52c39d4ef548f07..pull/586703/head))
Merge: [`127860636332b4d85809104ae6c17c1a795c562e`](https://github.com/NixOS/nixpkgs/commit/127860636332b4d85809104ae6c17c1a795c562e)

Logs: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/43025443058/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 9 packages built:

- beyond-identity
- gnome-keyring
- github-desktop
- lomiri.lomiri-history-service
- bitwarden-desktop
- lomiri.lomiri
- lomiri.lomiri-telephony-service
- lomiri.lomiri-session
- pantheon.elementary-session-settings

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- gnome-keyring
- github-desktop
- lomiri.lomiri-history-service
- lomiri.lomiri-telephony-service
- lomiri.lomiri
- lomiri.lomiri-session
- pantheon.elementary-session-settings

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
