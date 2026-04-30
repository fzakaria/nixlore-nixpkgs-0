From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound-full: 1.24.2 -> 1.25.0
Date: Thu, 30 Apr 2026 15:54:19 +0000
Message-ID: <514754.c4353993324@nixpkgs.nixlore.dev>
In-Reply-To: <514754@nixpkgs.nixlore.dev>
References: <514754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514754#issuecomment-4353993324
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to resolve this build failure: https://hydra.nixos.org/build/326087989. A merge is appreciated :D
(`nix build github:r-ryantm/nixpkgs/auto-update/unbound-full#python313Packages.pyunbound` works!)
