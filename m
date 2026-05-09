From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: support propagatedBuildInputs in crate overrides
Date: Sat, 09 May 2026 05:49:41 +0000
Message-ID: <503956.c4411633667@nixpkgs.nixlore.dev>
In-Reply-To: <503956@nixpkgs.nixlore.dev>
References: <503956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503956#issuecomment-4411633667
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we get this merged? Small, self-contained change and no behavior change for crates that don't set `propagatedBuildInputs`.
