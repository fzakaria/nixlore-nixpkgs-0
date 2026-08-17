From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/gnome: don't restart gnome-session-monitor.service on switch
Date: Mon, 17 Aug 2026 19:19:18 +0000
Message-ID: <553542.c5319165947@nixpkgs.nixlore.dev>
In-Reply-To: <553542@nixpkgs.nixlore.dev>
References: <553542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553542#issuecomment-5319165947
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553542 --additional-package nixosTests.gnome-extensions --additional-package nixosTests.gnome`
Commit: `376e627e26fdc3a9d3efb6e8e8af43c0a5faec3b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.gnome
- nixosTests.gnome-extensions
