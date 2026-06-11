From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: move settings to a separate file
Date: Thu, 11 Jun 2026 16:59:08 +0000
Message-ID: <530490.c4682977928@nixpkgs.nixlore.dev>
In-Reply-To: <530490@nixpkgs.nixlore.dev>
References: <530490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530490#issuecomment-4682977928
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, where's `fmt.check` used? i only see `fmt.shell` used in `shell.nix`, `fmt.pkg` in `flake.nix`, but not `fmt.check`. and the attr is too small and generic to find elsewhere
