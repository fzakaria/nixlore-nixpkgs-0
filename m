From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Sat, 31 Jan 2026 06:35:05 +0000
Message-ID: <485208.rc2749106161@nixpkgs.nixlore.dev>
In-Reply-To: <485208.rc2748836903@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev> <485208.rc2748836903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208#discussion_r2749106161
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix

Why not let it search until it finds an available implementation? Why specify it directly?
