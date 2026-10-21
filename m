From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-oneapi-toolkit: 2026.0.1.27 -> 2026.2.0.667
Date: Wed, 21 Oct 2026 03:56:21 +0000
Message-ID: <576585.c6307653309@nixpkgs.nixlore.dev>
In-Reply-To: <576585@nixpkgs.nixlore.dev>
References: <576585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576585#issuecomment-6307653309
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `NIXPKGS_ALLOW_UNFREE=1 nix-shell maintainers/scripts/update.nix --argstr package intel-oneapi-toolkit --argstr skip-prompt true` on b35e38b10f56. The package.nix it wrote is the same as in 1afb59c58bbe.
