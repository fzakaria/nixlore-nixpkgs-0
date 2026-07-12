From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: drop orphaned `x86_64-darwin` packages
Date: Sun, 12 Jul 2026 20:22:32 +0000
Message-ID: <541159.rc3567052412@nixpkgs.nixlore.dev>
In-Reply-To: <541159.rc3567032481@nixpkgs.nixlore.dev>
References: <541159@nixpkgs.nixlore.dev> <541159.rc3567032481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541159#discussion_r3567052412
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dx/dxmt/package.nix b/pkgs/by-name/dx/dxmt/package.nix

FWIW, we’re hoping to have native Wine for `aarch64-darwin` by 26.11. Maybe this can be adapted for that?
