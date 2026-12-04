From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Fri, 04 Dec 2026 16:49:14 +0000
Message-ID: <595488.rc4802862513@nixpkgs.nixlore.dev>
In-Reply-To: <595488.patch.4da5e0890b85@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.patch.4da5e0890b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4802862513
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/w3m.nix b/nixos/tests/w3m.nix

nit: the NixOS test commit message doesn't follow the convention.

`nixos/test/w3m: init` -> `nixos/tests/w3m: init`, that's the prefix used for tests in the history.
