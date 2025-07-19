From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] nix-tree: 0.6.1 -> 0.6.3
Date: Sat, 19 Jul 2025 10:15:28 +0000
Message-ID: <426475.c3092237849@nixpkgs.nixlore.dev>
In-Reply-To: <426475@nixpkgs.nixlore.dev>
References: <426475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426475#issuecomment-3092237849
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use <https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/haskell-modules/replacements-by-name/README.md>, see e.g. https://github.com/NixOS/nixpkgs/pull/364210. You can easily generate the necessary package expression using `cabal2nix`.
