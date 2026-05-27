From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: add nushell-integration test
Date: Wed, 27 May 2026 10:55:32 +0000
Message-ID: <500432.c4553881184@nixpkgs.nixlore.dev>
In-Reply-To: <500432@nixpkgs.nixlore.dev>
References: <500432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500432#issuecomment-4553881184
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we then not also include this test in nushell itself so that it runs when nushell is updated? Otherwise we will only notice the incompatibilities due to new nushell releases when we update atuin afterwards.

See [this discussion in the nushell/zoxide PR](https://github.com/NixOS/nixpkgs/pull/381384#issuecomment-2708156406).
