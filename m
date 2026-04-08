From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Wed, 08 Apr 2026 06:15:46 +0000
Message-ID: <481765.c4204216992@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4204216992
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @vcunat, I've built the groff nixpkg using `nix build .#groff` many, *many* times on aarch64-darwin while working on this PR, so I'm somewhat stumped the build error reported by hydra did not show up for me. Guess that's why we have hydra :)

Thanks, @mdaniels5757, for helping out, diving deeper, and providing a fix, very much appreciated 🙏
